"""Read-only CGI telemetry against controlled command output; no ONU access."""
import json,os,subprocess,tempfile
from pathlib import Path
P=Path(__file__).resolve().parent
from release import VERSION
import devpath
with tempfile.TemporaryDirectory(dir=P) as tmp:
 r=Path(tmp);(r/'log').touch()
 stub='''#!/usr/bin/python3
import sys,json,time
from pathlib import Path
r=Path(__file__).parent;a=sys.argv[1:]
with (r/'log').open('a') as f:f.write(json.dumps(a)+'\\n')
if 'set' in a or 'setenv' in a:sys.exit(99)
if a[:3]==['gpon','get','onu-state']:print('ONU State: 4')
elif a==['gpon','get','password']:print('password: 0000000000 ')
elif a==['gpon','get','password-hex']:print('password: 0x30303030303030303030')
elif a[:3]==['mib','get','84']:
 if len(a)==3:print('EntityID: 0x0101\\nEntityID: 0x0202')
 else:print('EntityID: '+a[3]+'\\nFwdOp: 0x02\\nrule PRI 0 VID 109\\nPassword: DO-NOT-EXPORT')
elif a[:2]==['mib','get']:
 if a[2]=='171':print('EntityID: 0x0001\\nFilter Inner : PRI 8,VID 4095, TPID 0\\nTreatment Outer : PRI 1,VID 109, TPID 4')
 elif a[2]=='256':print('SerialNum: DO-NOT-EXPORT\\nVendorID: ELTX')
 else:print('No entries')
elif a[:2]==['get','loidauth']:print('LOID auth status: 0')
elif a[:2]==['get','sn']:print('Serial Number: DO-NOT-EXPORT')
elif a[0] in ['get','getenv']:print(a[1]+'=0')
else:print('value: -19.25 dBm')
'''
 for n in ['flash','nv','diag','omcicli']:(r/n).write_text(stub);(r/n).chmod(0o755)
 (r/'uuid').write_text('12345678-1234-1234-1234-123456789abc\n')
 lib=(P/'src/odi-diagnostics.sh').read_text().replace('/bin/diag',str(r/'diag')).replace('/bin/omcicli',str(r/'omcicli'))
 (r/'diagnostics.sh').write_text(lib)
 devbin=devpath.make(r)
 api=(P/'src/api.cgi').read_text().replace('/etc/scripts/odi-terminal.sh',str(P/'src/odi-terminal.sh')).replace('/etc/scripts/odi-log-lib.sh',devpath.logging_fixture(r)).replace('PATH=/bin:/sbin:/usr/bin:/usr/sbin','PATH='+devbin).replace('/tmp/odi-panel',str(r/'runtime')).replace('/etc/scripts/flash',str(r/'flash')).replace('/bin/nv',str(r/'nv')).replace('/etc/scripts/odi-diagnostics.sh',str(r/'diagnostics.sh')).replace('/proc/sys/kernel/random/uuid',str(r/'uuid')).replace('/etc/scripts/odi-mods-lib.sh',str(P/'src/odi-mods-lib.sh'))
 (r/'api.cgi').write_text(api)
 def read(query,user='admin'):
  p=subprocess.run(['/bin/sh',str(r/'api.cgi')],env={**os.environ,'REQUEST_METHOD':'GET','QUERY_STRING':query,'REMOTE_USER':user},capture_output=True,text=True,timeout=65)
  body=p.stdout.split('\n\n')[-1];result={}
  for line in body.splitlines():
   if '=' in line:
    key,h=line.split('=',1);result[key]=bytes.fromhex(h).decode()
  return p.stdout+(('\nstderr: '+p.stderr) if p.stderr else ''),result
 raw,out=read('diagnostics');assert out.get('ok')=='1',(raw,out);assert out['panel_version']==VERSION;assert 'VID 109' in out['me_84'] and 'FwdOp' in out['me_84'];assert out['me_84'].count('EntityID:')==2
 assert 'DO-NOT-EXPORT' not in raw and '[redacted]' in out['me_84'];assert 'ONU State: 4' in out['pon_state'];assert 'VID 4095' in out['me_171']
 commands=[json.loads(s) for s in (r/'log').read_text().splitlines()];assert all('set' not in a and 'setenv' not in a for a in commands);assert ['mib','get','84','0x0202'] in commands
 for me in [11,47,329,256,257,45,266,268,262,84,171,78,79,277,7]:assert ['mib','get',str(me)] in commands,me
 assert commands.index(['dump','conn'])<commands.index(['mib','get','11'])
 assert 'DO-NOT-EXPORT' not in out['me_256'] and 'VendorID: ELTX' in out['me_256']
 assert out['pon_state_end']==out['pon_state'] and int(out['sampled_uptime_end'])>=int(out['sampled_uptime'])
 assert out['collection_incomplete']=='0'
 for key in ['DEVICE_TYPE','DUAL_MGMT_MODE','OMCI_DBGLVL','OMCI_LOGFILE']:assert out[key]=='0'
 # Exercise the exhausted budget without waiting 45 seconds or running a command.
 before=(r/'log').read_text();(r/'deadline').mkdir()
 p=subprocess.run(['/bin/sh','-c','. "$1"; diag_now() { printf 100; }; diag_started=0; diag_incomplete=0; DWORK=$2; diag_run "$3" get sn; printf "%s\\n" "$diag_incomplete"; cat "$DWORK/out"','test',str(r/'diagnostics.sh'),str(r/'deadline'),str(r/'omcicli')],capture_output=True,text=True,env={**os.environ,'PATH':devbin},timeout=15)
 assert p.returncode==0 and p.stdout=='1\nREAD_ERROR collection deadline\n',(p.stdout,p.stderr)
 assert (r/'log').read_text()==before
 raw,out=read('operation');assert out['ok']=='1'
 raw,out=read('diagnostics','');assert '403' in raw
 raw,out=read('ploam');assert out['ok']=='1' and '0000000000' in out['ploam_text'] and '0x30303030303030303030' in out['ploam_hex'] and out['ploam_text_rc']==out['ploam_hex_rc']=='0',(raw,out)
 assert not (r/'runtime/read.lock').exists()
 raw,out=read('ploam','');assert '403' in raw
 raw,out=read('telemetry');assert '3030303030' not in raw and 'password: 0' not in str(out)
 (r/'runtime/write.lock').mkdir();raw,out=read('telemetry');assert '503' in raw
 (r/'runtime/firmware-phase').write_text('writing');(r/'runtime/firmware-error').write_text('READBACK')
 raw,out=read('operation');assert out['ok']=='1' and out['firmware_phase']=='writing' and out['firmware_error']=='READBACK'
 (r/'runtime/write.lock').rmdir()
 raw,out=read('mib=84;reboot');assert '400' in raw
 # A failed command has a bounded wait and an explicit error marker.
 (r/'diag').write_text('#!/bin/sh\nsleep 10\n');(r/'diag').chmod(0o755)
 raw,out=read('telemetry');assert out['panel_version']==VERSION;assert 'READ_ERROR' in out.get('pon_state',''),(raw,out)
 report={'result':'passed','scope':'host shell; fixed command fixtures; no device writes','checks':['ME enumeration and per-entity attributes','VLAN 109 and special VID preserved','serial/password and ONU-G SerialNum redaction','expanded UNI/bridge/VEIP/ONU-G topology','connections captured before MIB','start/end PON and uptime','read-only device type and OMCI log settings','collection deadline flag without command execution','no settings writes','authentication guard','write-lock guard','unknown queries rejected','bounded failed reads','operation status endpoint']}
 (P/'diagnostics-test-report.json').write_text(json.dumps(report,indent=2));print('Diagnostics read and redaction checks passed')
