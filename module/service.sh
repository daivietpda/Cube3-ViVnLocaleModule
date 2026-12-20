#!/system/bin/sh
MODDIR=${0%/*}
. "$MODDIR/common/locale_config.sh"

i=0
while [ "$i" -lt 60 ]; do
  if [ "$(getprop sys.boot_completed)" = "1" ]; then
    break
  fi
  i=$((i + 1))
  sleep 2
done

apply_locale_props
apply_system_locales

{
  echo "date=$(date)"
  echo "ro.product.locale=$(getprop ro.product.locale)"
  echo "persist.sys.locale=$(getprop persist.sys.locale)"
  echo "persist.sys.language=$(getprop persist.sys.language)"
  echo "persist.sys.country=$(getprop persist.sys.country)"
  echo "persist.sys.wifi.country_code=$(getprop persist.sys.wifi.country_code)"
  echo "persist.sys.timezone=$(getprop persist.sys.timezone)"
  echo "system_locales=$(settings get system system_locales 2>/dev/null)"
} > /data/local/tmp/firetv_vi_vn_locale.log
