# ZigStar TI CC2652P Flasher Add-on

## Installation

Click on the button below:

[![Open your Home Assistant instance and show the add add-on repository dialog with a specific repository URL pre-filled.](https://my.home-assistant.io/badges/supervisor_add_addon_repository.svg)](https://my.home-assistant.io/redirect/supervisor_add_addon_repository/?repository_url=https%3A%2F%2Fgithub.com%2Fmercenaruss%2Fzigstar_addons)

Or, in your Home Assistant, navigate to _Configuration_ > _Add-ons, Backups & Supervisor_ > _Add-on Store_ > _..._ > _Repositories_ and add to the list.

```txt
https://github.com/mercenaruss/zigstar_addons
```

1. Navigate in your Home Assistant frontend to **Settings** -> **Add-ons, Backup & Supervisor** -> **Add-on Store**.
2. Find the "ZigStar TI CC2652 FW Flasher" add-on and click it.
3. Click on the "INSTALL" button.

## How to use

**Stop ZHA or Zigbee2MQTT first.** Only one program can use the radio at a time.

1. Set `connection`:
   - **LAN:** enter `network_device` as `IP_ADDRESS:PORT`. The add-on puts the radio into
     bootloader mode itself (XZG and ESPHome based firmware are supported).
   - **USB:** select `device`. Sonoff dongles are recognised automatically. Other adapters may
     need the BSL button held while plugging them in.
2. Pick `firmware_type`: coordinator or router.
3. Start the add-on and watch the log.

The add-on reads the chip type and downloads the matching Z-Stack build (coordinator 20250321,
router 20250403), verifying its checksum. The files are unmodified copies of
[Koenkk/Z-Stack-firmware](https://github.com/Koenkk/Z-Stack-firmware) releases, kept in
[zigstar_gateways](https://github.com/mercenaruss/zigstar_gateways/tree/main/files/Firmware/Z-Stack). If it cannot identify the chip,
it stops without erasing anything.

| Detected chip      | Build used                                        |
| ------------------ | ------------------------------------------------- |
| CC2652P, CC1352P   | CC1352P2_CC2652P, `launchpad` or `other` layout   |
| CC2652P7, CC1352P7 | CC1352P7 (UZG-01 v0.2 and up)                     |
| CC2652R            | CC2652R                                           |
| CC2652RB           | CC2652RB                                          |
| CC2652R7           | CC2652R7                                          |

The board layout cannot be read from the chip. Keep `launchpad` unless your hardware vendor says
`other`. To flash any other file, enter `custom_firmware_url`.

## Backup before flashing

Flashing erases the radio, including its Zigbee network. When `firmware_type` is `coordinator`,
the add-on first saves the network to `/share/zigstar-cc2652-flasher/` and **stops without
erasing if that fails**.

- A radio without a network has nothing to save, and flashing continues.
- Turn `backup_before_flash` off for a blank or broken radio, or one running router firmware.
- No backup is taken when `firmware_type` is `router`, even if the radio is a coordinator now.
- A backup contains your network key, so keep it private.
- To restore it, use the ZigStar Zigpy CLI Tools add-on (copy the file to
  `/share/zigstar-zigpy-cli-tools/`), or let Zigbee2MQTT restore from its own backup.

## Configuration

| Configuration       | Description                                                  |
| ------------------- | ------------------------------------------------------------ |
| connection          | `LAN` or `USB`                                               |
| network_device      | `IP_ADDRESS:PORT`, used with LAN                             |
| device              | Serial port of the radio, used with USB                      |
| firmware_type       | `coordinator` or `router`                                    |
| board_layout        | `launchpad` or `other`, only for CC2652P / CC1352P2          |
| custom_firmware_url | Direct link to a `.zip`, replaces the built-in build         |
| backup_before_flash | Back up the coordinator network first (default on)           |
| detect_only         | Only report the chip type, nothing is flashed                |
| baudrate (optional) | Default 500000; use 115200 for modules wired to a UART       |
| write_ieee          | Write a custom IEEE address while flashing                   |
| ieee                | IEEE address, format `00:12:4b:aa:bb:cc:dd:ee`               |

## Support

Got questions? Open an issue at https://github.com/mercenaruss/zigstar_addons/issues
