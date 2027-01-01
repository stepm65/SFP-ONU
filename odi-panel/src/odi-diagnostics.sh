#!/bin/sh
# Fixed read operations only. No command or ME ID comes from HTTP input.
diag_now() { IFS=' ' read -r tick rest </proc/uptime; printf '%s' "${tick%%.*}"; }
diag_redact() {
 awk '{
  line=tolower($0)
  if(line ~ /(password|passwd|pwd|ploam|loid[ :=]|mac_key|csrf|challenge|serial|(^|[ :])sn[ :=])/) print "[redacted]"
  else print
 }'
}
diag_run() {
 if [ $(($(diag_now) - diag_started)) -ge 45 ]; then printf 'READ_ERROR collection deadline\n' >"$DWORK/out"; diag_incomplete=1; return; fi
 "$@" >"$DWORK/out" 2>&1 & read_pid=$!
 (sleep 2; kill -TERM "$read_pid" 2>/dev/null; sleep 1; kill -KILL "$read_pid" 2>/dev/null) & timer_pid=$!
 wait "$read_pid"; rc=$?
 kill "$timer_pid" 2>/dev/null; wait "$timer_pid" 2>/dev/null
 [ "$rc" = 0 ] || printf '\nREAD_ERROR rc=%s\n' "$rc" >>"$DWORK/out"
}
diag_read() {
 label=$1; shift
 diag_run "$@"
 output=$(awk 'NR<=160 {if(length($0)>600)$0=substr($0,1,600);print}NR==161{print "[output truncated]"}' "$DWORK/out" | diag_redact)
 emit "$label" "$output"
}
diag_mib() {
 me=$1
 diag_run /bin/omcicli mib get "$me"
 cp "$DWORK/out" "$DWORK/mib"
 # This firmware lists entities first; attributes require a second read per entity.
 # The old first-12 limit hid all upstream priority queues behind downstream IDs.
 awk -v me="$me" 'tolower($1)=="entityid:" && $2~/^0x[0-9A-Fa-f]+$/ && !seen[$2]++ {
  if(me==277 && $2~/^0x[89aAbBcCdDeEfF][0-9A-Fa-f]{3}$/)up[++u]=$2;else other[++n]=$2
 }END{for(i=1;i<=u;i++)print up[i];for(i=1;i<=n;i++)print other[i]}' "$DWORK/mib" >"$DWORK/entities"
 entity_count=0
 : >"$DWORK/details"
 while IFS= read -r entity; do
  entity_count=$((entity_count+1))
  if [ "$entity_count" -gt 12 ]; then printf '[entity list truncated after 12]\n' >>"$DWORK/details"; break; fi
  [ "${#entity}" -le 6 ] || continue
  diag_run /bin/omcicli mib get "$me" "$entity"
  printf '\nEntityID: %s\n' "$entity" >>"$DWORK/details"
  # Some versions repeat the ID in the detail read. Keep one record delimiter.
  awk 'tolower($1)!="entityid:"' "$DWORK/out" >>"$DWORK/details"
 done <"$DWORK/entities"
 [ ! -s "$DWORK/details" ] || cp "$DWORK/details" "$DWORK/mib"
 emit "me_$me" "$(awk 'NR<=350{if(length($0)>600)$0=substr($0,1,600);print}NR==351{print "[output truncated]"}' "$DWORK/mib" | diag_redact)"
}
# The password the PON driver holds now. Requested only from the registration form;
# telemetry and diagnostics stay redacted.
diag_ploam() {
 [ ! -d "$STATE/write.lock" ] || return 1
 mkdir "$STATE/read.lock" 2>/dev/null || return 1
 DWORK=$STATE/read.lock
 diag_started=$(diag_now); diag_incomplete=0
 trap 'rm -r "$DWORK"' 0
 trap 'exit 1' 1 2 15
 headers
 diag_run /bin/diag gpon get password
 emit ploam_text "$(awk 'NR<=8{print substr($0,1,200)}' "$DWORK/out")"
 diag_run /bin/diag gpon get password-hex
 emit ploam_hex "$(awk 'NR<=8{print substr($0,1,200)}' "$DWORK/out")"
 emit ok 1
}
diag_collect() {
 [ ! -d "$STATE/write.lock" ] || return 1
 mkdir "$STATE/read.lock" 2>/dev/null || return 1
 DWORK=$STATE/read.lock
 if [ -d "$STATE/write.lock" ]; then rm -r "$DWORK"; return 1; fi
 diag_started=$(diag_now)
 diag_incomplete=0
 trap 'rm -r "$DWORK"' 0
 trap 'exit 1' 1 2 15
 headers
 emit panel_version "$PANEL_VERSION"
 emit sampled_uptime "$(diag_now)"
 emit uptime "$(cat /proc/uptime)"
 emit memory "$(awk '/MemTotal:|MemAvailable:|MemFree:/{print}' /proc/meminfo)"
 emit firmware_status "$(cat "$STATE/firmware-status" 2>/dev/null)"
 emit firmware_phase "$(cat "$STATE/firmware-phase" 2>/dev/null)"
 emit firmware_error "$(cat "$STATE/firmware-error" 2>/dev/null)"
 emit link_actual "$(cat /proc/lan_sds/lan_sds_cfg 2>/dev/null)"
 for key in PON_MODE DEVICE_TYPE DUAL_MGMT_MODE OMCI_DBGLVL OMCI_LOGFILE VLAN_CFG_TYPE VLAN_MANU_MODE LAN_SPEED_MODE LAN_SDS_MODE OMCI_TM_OPT OMCI_CUSTOM_ME OMCI_VEIP_SLOT_ID; do emit "$key" "$(get_flash "$key")"; done
 diag_read pon_state /bin/diag gpon get onu-state
 for metric in rx-power tx-power temperature voltage bias-current; do
  diag_read "optic_$metric" /bin/diag pon get transceiver "$metric"
 done
 diag_read runtime_sn /bin/omcicli get sn
 diag_read loid_auth /bin/omcicli get loidauth
 diag_read auth_uptime /bin/omcicli get authuptime
 emit event_log "$(cat "$STATE/events.log.1" "$STATE/events.log" 2>/dev/null | diag_redact)"
 emit logger_status "$(cat "$STATE/logger-status" 2>/dev/null)"
 emit mods_status "$(cat "$STATE/mods-status" 2>/dev/null)"
 emit mods_log "$(cat "$STATE/mods.log" 2>/dev/null | diag_redact)"
 for item in status ingress egress ability ports; do emit "uplink_$item" "$(cat "$STATE/uplink-$item" 2>/dev/null)"; done
 if [ "$QUERY_STRING" = diagnostics ]; then
  # Capture connections first, then the UNI/bridge topology omitted in 1.9.7.
  diag_read connections /bin/omcicli dump conn
  diag_read upstream_queue0 /bin/omcicli mib get 277 0x8000
  diag_read port_status /bin/diag port get status port all
  diag_read bandwidth_ingress /bin/diag bandwidth get ingress port all
  diag_read bandwidth_egress /bin/diag bandwidth get egress port all
  diag_read upstream_flows /bin/diag gpon show us-flow
  diag_read tcont0_queues /bin/diag pon get t-cont 0 queue-list
  diag_read tcont0_queue0 /bin/diag pon get t-cont 0 queue-id 0
  for class in 11 47 329 256 257 45 266 268 262 84 171 78 79 277 278 280 7; do diag_mib "$class"; done
  for class in 84 171; do emit "baseline_$class" "$(cat "$STATE/baseline-$class" 2>/dev/null | diag_redact)"; done
  emit baseline_uptime "$(cat "$STATE/baseline-uptime" 2>/dev/null)"
  emit firmware_log "$(cat "$STATE/firmware-update.log" 2>/dev/null | diag_redact | awk 'NR<=100{print}')"
 fi
 # A collection is not atomic: preserve both ends of the sampling interval.
 # Reserve a bounded read for the final state even if the MIB budget expired.
 diag_saved_start=$diag_started
 diag_started=$(diag_now)
 diag_read pon_state_end /bin/diag gpon get onu-state
 emit sampled_uptime_end "$(diag_now)"
 diag_started=$diag_saved_start
 emit collection_incomplete "$diag_incomplete"
 emit collection_seconds "$(($(diag_now) - diag_started))"
 emit ok 1
 rm -r "$DWORK"; trap - 0 1 2 15
}
