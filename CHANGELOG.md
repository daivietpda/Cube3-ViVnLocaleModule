# Changelog

## v1.0.1 (versionCode 101)

- Author in module.prop is now `daivietpda` (was `Cube3`). No change to what the module does.

## v1.0.0 (versionCode 100)

- First public release.
- Sets the default language to Vietnamese (`vi`) and the region to Vietnam (`VN`) at boot: `ro.product.locale`, `persist.sys.locale`, `persist.sys.language`, `persist.sys.country`, `persist.sys.wifi.country_code`, and the time zone `Asia/Ho_Chi_Minh`.
- After boot, sets `system_locales` to `vi-VN` if it is not already Vietnamese.
- Adds `updateJson` to module.prop so Magisk can check for new versions.
