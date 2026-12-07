# ZigStar Zigpy CLI Tools

## How to use

1. **Stop ZHA or Zigbee2MQTT.** Only one program can use the coordinator at a time.
2. For a network coordinator, enter `network_device` as `IP_ADDRESS:PORT`.
   For a USB coordinator, enable `usb_mode` and select `device`.
3. Pick the `radio_type` and `baudrate` matching your coordinator firmware.
4. Pick an `action`, start the add-on and read the log.

## Actions

| Action      | What it does                                   | Changes the coordinator |
| ----------- | ---------------------------------------------- | ----------------------- |
| info        | Read the network information                   | No                      |
| backup      | Save the network to a file                     | No                      |
| energy-scan | Measure interference on the Zigbee channels    | No                      |
| restore     | Write a backup to the coordinator              | **Yes**                 |
| form        | Create a new network                           | **Yes**                 |
| reset       | Erase the network                              | **Yes**                 |

`restore`, `form` and `reset` only run when `confirm_destructive` is enabled.
Take a backup first, and disable `confirm_destructive` again afterwards.

Silicon Labs adapters can only have their IEEE address rewritten once. Restoring a backup
from a different adapter may be refused for that reason.

## Backups

Backups are stored in `/share/zigstar-zigpy-cli-tools/`. Leave `backup_filename` empty to get a
timestamped name. Existing files are never overwritten. A backup contains your Zigbee network
key, so keep it private.

## Support

Got questions? Open an issue at https://github.com/mercenaruss/zigstar_addons/issues
