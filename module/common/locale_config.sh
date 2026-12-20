#!/system/bin/sh

TARGET_LOCALE="vi-VN"

LOCALE_PROPS="ro.product.locale=vi-VN
persist.sys.locale=vi-VN
persist.sys.language=vi
persist.sys.country=VN
persist.sys.wifi.country_code=VN
persist.sys.timezone=Asia/Ho_Chi_Minh"

apply_locale_props() {
  echo "$LOCALE_PROPS" | while IFS="=" read -r key val; do
    [ -z "$key" ] && continue
    resetprop -n "$key" "$val" 2>/dev/null || resetprop "$key" "$val"
  done
}

apply_system_locales() {
  current_locales=$(settings get system system_locales 2>/dev/null)
  case "$current_locales" in
    "$TARGET_LOCALE"*) ;;
    *) settings put system system_locales "$TARGET_LOCALE" ;;
  esac
}
