SKIPUNZIP=0

[ "$API" -ge 24 ] || abort "Requires Android 7.0+ (API 24+)"

set_perm "$MODPATH/common/locale_config.sh" 0 0 0755
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755

if [ "$(getprop sys.boot_completed)" = "1" ]; then
  . "$MODPATH/common/locale_config.sh"
  apply_locale_props
  apply_system_locales
fi
