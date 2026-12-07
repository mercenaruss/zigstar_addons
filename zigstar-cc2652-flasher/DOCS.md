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

The add-on needs a TI CC2652P wireless module accessible through a network
serial port (defined by IP address and port) or other USB-based wireless adapters.

# For Network connected coordinators:

1. In the add-on configuration enter the IP_ADDRESS:port in the Network Device entry form
2. Select any serial device to make the form happy
3. Disable USB flashing
4. Select to enable the BSL trigger of the bootloader for network coordinators.
   Both XZG firmware and ESPHome based firmware are supported.
5. **Enable required firmware toggle** or enter the url for the Z-Stack Firmware - use a direct download link to the .zip
   example: [copy](https://github.com/Koenkk/Z-Stack-firmware/releases/download/Z-Stack_3.x.0_coordinator_20250321/CC1352P2_CC2652P_launchpad_coordinator_20250321.zip)
6. Start the add-on.
7. Flashing procedure will take 5-6 minutes for network devices
8. Monitor the flash by going to the addon log page and refreshing periodically.

# For USB attached coordinators:

1. In the add-on configuration enter some text into the Network Device entry form to make the form happy
2. Select the correct serial device from the list of devices detect, Toggle the switch to enable USB Flash
   (Coordinator must be in bootloader mode before addon is started, hold BSL button while plugging into USB) Not applicable to Sonoff.
3. **Enable required firmware toggle** or enter the url for the Z-Stack Firmware - use a direct download link to the .zip
   example: [copy](https://github.com/Koenkk/Z-Stack-firmware/releases/download/Z-Stack_3.x.0_coordinator_20250321/CC1352P2_CC2652P_launchpad_coordinator_20250321.zip)
4. Start the add-on.
5. Monitor the flash procedure by going to the addon log page, and refreshing periodically.

## Configuration

Add-on configuration:

| Configuration           | Description                                   |
| ----------------------- | --------------------------------------------- |
| device                  | Serial service where the TI radio is attached |
| network_device          | Network Serial port (IP_ADDRESS:PORT)         |
| usb_mode                | Flash a USB device instead of a network one   |
| sonoff                  | Use the Sonoff USB bootloader sequence        |
| write_ieee              | Write a custom IEEE address to the device     |
| ieee                    | IEEE address, format `00:12:4b:aa:bb:cc:dd:ee` |
| baudrate (optional)      | Serial baudrate for the bootloader (default 500000; use 115200 for direct UART modules) |
| trigger_bsl             | Trigger bootloader mode on network devices    |
| launchpad_fw / cc1352p7_fw / other_fw | Flash the matching coordinator firmware |
| cc1352p7_router_fw      | Flash the CC1352P7 router firmware            |
| detect_only             | Only report the chip type, nothing is flashed |
| firmware_url (optional) | Custom URL to flash firmware from             |

## Support

Got questions? Open an issue at https://github.com/mercenaruss/zigstar_addons/issues
