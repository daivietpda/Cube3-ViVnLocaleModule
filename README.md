# Fire TV Cube 3 - Vietnamese Locale & Region (vi-VN)

**A Magisk module that makes Vietnamese (`vi`) the default language and Vietnam (`VN`) the region on Fire TV Cube 3rd Gen (`gazelle`, Android 9 / FireOS 7), similar to MoreLocale 2.** It needs no app and changes nothing in `/system`: turn the module off or remove it and the Cube goes back to its own settings at the next restart.

## What it sets

At every boot (`post-fs-data.sh` and again in `service.sh`, with `resetprop`):

| Property | Value |
|---|---|
| `ro.product.locale` | `vi-VN` |
| `persist.sys.locale` | `vi-VN` |
| `persist.sys.language` | `vi` |
| `persist.sys.country` | `VN` |
| `persist.sys.wifi.country_code` | `VN` |
| `persist.sys.timezone` | `Asia/Ho_Chi_Minh` |

Once boot has finished, it also sets the system setting `system_locales` to `vi-VN` if it does not already start with it. When installed on a running Cube, the installer applies the same settings straight away.

Each boot writes what was set to `/data/local/tmp/firetv_vi_vn_locale.log`.

## What you need

| | |
|---|---|
| **Box** | Fire TV Cube 3rd Gen (`gazelle`, Android 9 API 28, FireOS 7) rooted with Magisk (other Android 7.0+ boxes should work too) |
| **Magisk** | v20.4 or newer |

## Install

From the [Cube3 Module Store](https://github.com/daivietpda/Cube3-ModuleStore) (category *System*), from the Magisk app (**Modules → Install from storage**), or with `adb`:

```sh
adb connect <cube-ip>:5555
adb push firetv-vi-vn-locale-v1.0.0.zip /data/local/tmp/
adb shell su -c "magisk --install-module /data/local/tmp/firetv-vi-vn-locale-v1.0.0.zip"
adb reboot
```

### Check it is working

```sh
adb shell cat /data/local/tmp/firetv_vi_vn_locale.log
adb shell getprop persist.sys.locale
```

## Build

```sh
./build.sh   # -> dist/firetv-vi-vn-locale-<version>.zip
```

Needs bash and python3. The build is reproducible: the same `module/` gives the same zip and SHA-256.

## Update checks

`module.prop` has an `updateJson` line pointing at [`update.json`](update.json), so Magisk and the Cube3 Module Store can tell when a newer release is out. See [CHANGELOG.md](CHANGELOG.md).

## License

[MIT](LICENSE). Made by Cube3 (daivietpda).

---

## Tiếng Việt

Module Magisk đặt **tiếng Việt (`vi`)** làm ngôn ngữ mặc định và **Việt Nam (`VN`)** làm khu vực trên Fire TV Cube thế hệ 3 (`gazelle`), giống MoreLocale 2. Module còn đặt mã quốc gia Wi-Fi `VN` và múi giờ `Asia/Ho_Chi_Minh`. Không sửa `/system`: tắt hoặc gỡ module rồi khởi động lại là Cube trở về cài đặt cũ.

- Cài từ Cube3 Module Store (mục *Hệ thống*), từ app Magisk, hoặc bằng `adb` như ở trên.
- Kiểm tra: `adb shell cat /data/local/tmp/firetv_vi_vn_locale.log`.
- Cần Magisk v20.4 trở lên.
