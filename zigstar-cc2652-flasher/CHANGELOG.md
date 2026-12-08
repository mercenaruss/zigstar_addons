# Changelog

## 0.8.1

- Download the built-in firmware from ZigStar's own copies (same files and checksums as before)

## 0.8.0

- Back up the coordinator network to `/share/zigstar-cc2652-flasher/` before flashing. Flashing stops if the backup fails; turn `backup_before_flash` off for blank, broken or router radios

## 0.7.2

- Remove the deprecation warning shown by s6-overlay at start

## 0.7.1

- Shorter flash log: progress every 10% instead of one line per packet

## 0.7.0

**Settings changed: check them before you start the add-on.** The previous settings no longer apply.

- If you flash router firmware, set `firmware_type` to `router`. The default is coordinator
- If you flash over USB, set `connection` to `USB`. The default is LAN
- Enter a custom file in `custom_firmware_url`
- The chip is detected and the matching build is chosen automatically, replacing the firmware toggles
- Sonoff dongles are recognised automatically
- Over LAN the bootloader is always triggered
- Router builds updated to 20250403

## 0.6.0

- Add `detect_only`: report the connected chip type without erasing or flashing anything. Sonoff USB dongles are recognised automatically in this mode

## 0.5.1

- Fix the "other" (Ebyte) firmware option, whose download link no longer existed; it now flashes build 20250321 with a checksum
- Fix dead example links in the documentation
- Show the firmware build date in the option names

## 0.5.0

- Add CC1352P7 router firmware toggle. This add-on replaces the separate "ZigStar TI CC2652P7 FW Flasher", which has been removed

## 0.4.4

- Replace deprecated `bashio::addon.*` calls

## 0.4.3

- Move base image to Python 3.15
- Add bootloader triggering for XZG firmware (`/cmdZigBSL`) and restart the Zigbee chip after flashing
- Fix `trigger_bsl` aborting the flash on devices that do not have the ESPHome endpoints

## 0.4.2

- Download firmware with `curl --fail`, retries and timeouts over HTTPS only; exit with an error instead of reporting success when it fails
- Quote shell variables and use a temporary working directory
- Add optional `baudrate` setting for modules wired directly to a UART
- Add optional IEEE address writing (`write_ieee`, `ieee`)
- Move base image to Python 3.13 / Alpine 3.22
- Use firmware from the TubesZB repository (20250321 builds, pinned commit) with SHA256 verification
- Add AppArmor profile
- **Breaking:** the `armhf`, `armv7` and `i386` architectures are no longer supported; only `amd64` and `aarch64` are built
- Move base image into the Dockerfile
- Fix "Missing required option" when saving a network-only configuration (no default `null` options)
- Fix repository links (`main` branch) and documentation

## 0.4.1

- Minor upgrade

## 0.4.0

- Increased the chip flashing speed by 5 to 10 times compared to previous versions

## 0.3.0

- Add CC2652P7 firmware toggle for UZG-01 v0.2 and up.
- Add CC2652P Others firmware toggle. Used in Ebyte Modules.

## 0.2.6

- Add firmware firmware description

## 0.2.5

- Fix Ukrainian language code

## 0.2.4

- Add TubesZB support
- Add Russian translation
- Add Ukrainian translation
- Change BSL Timer

## 0.2.3

- Fix bootloader mode for Sonoff ZBDongle-P

## 0.2.2

- Add support for Sonoff ZBDongle-P

## 0.2.1

- Fix addon link

## 0.2.0

- Added option for last KoenK firmware
- Removed flow_control
- Adjusted BSL mode for ZigStar Ethernet Devices
- Changed option descriptions

## 0.1.0

- Initial version release
