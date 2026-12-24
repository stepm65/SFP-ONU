# ODI Control Panel 1.11.0

[Русский](README.md) · **English**

A web interface for Realtek RTL9601D GPON SFP sticks based on **ODI SFU V1.1.8-240408 / X100SFP**. Configure connections, inspect diagnostics, manage profiles and update either firmware bank in English or Russian.

[Download TAR](https://github.com/stepm65/SFP-ONU/releases/download/v1.11.0/ODI-Panel-1.11.0-RU-EN-SFU-240408.tar) · [Release and source ZIP](https://github.com/stepm65/SFP-ONU/releases/tag/v1.11.0) · [Installation guide](odi-panel/docs/03-INSTALL-AND-RECOVERY-RU.md)

![Overview](docs/screenshots/en/overview.png)

Screenshots show the offline preview with fictional data. Download and open [preview.html](odi-panel/preview.html) locally; device writes are disabled.

## Interface

- **Status:** O1–O7 registration, optics charted over 5 minutes, 15 minutes or an hour while the panel is open, the router port and both banks. PON state and RX level always stay in the header.
- **PON / ONU:** GPON serial, PLOAM, LOID, OMCI settings, MAC and local MACKEY calculation.
- **Network:** VLAN, SFP mode and embedded LAN settings. WAN forms are enabled only when exposed by the factory menu.
- **Diagnostics:** OMCI tables, connection events and TCP syslog. Full debug captures RAW OMCI, private credentials and registration counters. A temporary ONU-G Reboot probe is off by default.
- **Diagnostics → Terminal:** run commands on the stick as root from the panel, without SSH. Off by default; turns on for 15 minutes and closes by itself. Local network only, one command at a time, up to 20 s and 64 KB of output, with Abort. Commands stay in the stick RAM and are not sent to syslog. Interactive programs (vi, top, less) do not work.
- **Profiles:** import, compare selected fields and export settings. Compatibility presets show changes before applying them.
- **System → Backup and restore:** device configuration backup, restore and separate reset actions. Save mod settings in a panel profile as well.
- **Firmware:** upload TAR to the inactive bank with validation before writing and a read-back check afterward. Boot selection and reboot are separate actions.
- **Sections and saving:** long pages show one section at a time; a list of changes appears before saving, with credentials masked.
- **Themes:** dark by default, light with the switch in the header or on the sign-in page.
- **RU / EN:** buttons in the header (in the menu on phones) and sign-in page preserve form drafts when switching language.
- **Fonts:** Exo 2 for text and headings, JetBrains Mono for values and logs. Font files ship inside the firmware; the panel makes no external requests (SIL OFL 1.1).
- **Sign out:** uses the factory session handler, confirms the sign-in page at the root address and opens `/`. No intermediate Logout page; unsaved changes still require confirmation.

| Profiles | Backup and restore |
|---|---|
| ![Profiles](docs/screenshots/en/profiles.png) | ![Backup](docs/screenshots/en/native-backup.png) |

![Diagnostics and temporary OMCI Reboot probe](docs/screenshots/en/reboot-probe.png)

![Firmware](docs/screenshots/en/firmware.png)

| Sign in | Mobile |
|---|---|
| ![Sign in](docs/screenshots/en/login.png) | ![Mobile](docs/screenshots/en/mobile.png) |

## Compatibility and installation

Requires the **SFU 240408** base, **X100SFP** hardware tag and flash layout: k0/k1 `0x14c000`, r0/r1 `0x274000`. A model name alone does not establish compatibility. The factory uploader does not perform the panel's additional checks.

1. Back up the device under System → Backup and restore, and export a profile for mod settings.
2. Under Firmware, select the running bank for the next boot, then upload the TAR into the other bank. Wait for a verified write.
3. Select the verified bank and reboot separately.
4. Open `http://<stick address>/` and check version **1.11.0** and PON registration.

For initial installation from factory firmware, use its Firmware Upgrade page after checking the platform and partitions. Upload TAR, not ZIP. If a write is unconfirmed, inspect its status before switching banks.

See [SHA256SUMS](firmware/SHA256SUMS) and [validation reports](firmware/reports/1.11.0/). MIPS handler, shell/CGI, FIFO, local TCP syslog and Chromium checks were run; physical testing of 1.11.0 remains pending. Reboot interception is a diagnostic experiment and does not guarantee Eltex connectivity. Compatibility with a particular OLT, including Eltex, depends on its configuration and OMCI implementation.

## Source and documentation

The Russian guides cover [installation](odi-panel/docs/03-INSTALL-AND-RECOVERY-RU.md), [Eltex NTU-1](odi-panel/docs/05-ELTEX-NTU1-RU.md), [syslog](odi-panel/docs/06-CONNECTION-LOGGING-RU.md), [full debug](odi-panel/docs/07-FULL-DEBUG-RU.md) and [web updates](odi-panel/docs/08-WEB-UPDATE-AND-SESSION-RU.md).

`odi-panel/src/` contains the panel and device scripts; `odi-panel/test_*` contains tests. Building requires Python 3, BeautifulSoup, Node.js and squashfs-tools with LZMA and pseudo-file support. Device scripts use only commands listed in `odi-panel/device-commands.txt`.

```sh
python3 odi-panel/build.py firmware/original/M110_sfp_ODI_SFU_240408.tar /usr/bin release-1.11.0-sfu
```

Releases are published automatically: when `odi-panel/VERSION` changes on `main`, `.github/workflows/release.yml` creates the `vX.Y.Z` tag itself (a manually pushed tag works too). It checks the tag against `odi-panel/VERSION` and the TAR in `firmware/` against `SHA256SUMS`, rebuilds the firmware as a cross-check, packages the ZIP and attaches TAR, ZIP and `SHA256SUMS` with notes from `firmware/RELEASE-vX.Y.Z.md`. Manually: Actions → Release → Run workflow with the tag.

Exo 2 and JetBrains Mono (SIL OFL 1.1) come from the Fontsource packages; files, license and checksums are in `odi-panel/src/fonts/`. Kernel and drivers are preserved from ODI SFU 240408. An exact-hash OMCI patch routes the normal ONU-G Reboot handler through the diagnostic switch; its default behavior performs the original restart. Boa includes the panel CGI routing patch. Mods are adapted from [Anime4000/RTL960x](https://github.com/Anime4000/RTL960x); upstream sources and license are preserved in `odi-panel/upstream/`. MD5 uses Paul Johnston's BSD-licensed implementation.
