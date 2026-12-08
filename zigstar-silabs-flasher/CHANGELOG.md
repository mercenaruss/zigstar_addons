# Changelog

## 0.2.0b1

Beta, not yet tested with a Silicon Labs radio.

- Update universal-silabs-flasher from 0.0.13 to 1.3.0
- `write_ieee` now stores the address in rewritable memory. With firmware that does not support this, it stops instead of writing the address permanently

## 0.1.5

- Remove the deprecation warning shown by s6-overlay at start

## 0.1.4

- Fix the add-on crashing on start with `No module named 'serial_asyncio'` (broken in 0.1.2 and 0.1.3)
- Pin the Python dependencies and return to Python 3.13
- Replace deprecated `bashio::addon.*` calls

## 0.1.3

- Move base image to Python 3.15

## 0.1.2

- Download firmware with `curl --fail`, retries and timeouts over HTTPS only; exit with an error instead of reporting success when it fails
- Quote shell variables and use a temporary working directory
- Move base image to Python 3.13 / Alpine 3.22
- Add Russian and Ukrainian translations
- Add AppArmor profile
- **Breaking:** the `armhf`, `armv7` and `i386` architectures are no longer supported; only `amd64` and `aarch64` are built
- Move base image into the Dockerfile
- Fix "Missing required option" when saving a network-only configuration (no default `null` options)
- Fix repository links (`main` branch) and documentation
- Add optional IEEE address writing (`write_ieee`, `ieee`)
- Remove unused `flow_control` option and fix `firmware_url` default
- Fix `BUILD_ARCH` build argument in Dockerfile

## 0.1.1

- Remove gpio from config

## 0.1.0

- Initial version release
