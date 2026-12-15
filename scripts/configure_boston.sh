#!/bin/bash

set -e

device_path="${1:-device/motorola/boston}"
maintainer="${2:-Boston Builder}"

if [ ! -d "$device_path" ]; then
  echo "Device tree not found: $device_path"
  exit 1
fi

board_config="${device_path}/BoardConfig.mk"
shrp_config="${device_path}/BoardConfigSHRP.mk"

cat > "$shrp_config" <<EOF
# Boston SHRP futuristic dashboard configuration
SHRP_PATH := ${device_path}
SHRP_MAINTAINER := ${maintainer}
SHRP_DEVICE_CODE := boston
SHRP_REC_TYPE := Treble
SHRP_DEVICE_TYPE := A/B
SHRP_AB := true
SHRP_HAS_RECOVERY_PARTITION := true
SHRP_EXPRESS := true
SHRP_EXPRESS_USE_DATA := true
SHRP_DARK := true
SHRP_STATUSBAR_RIGHT_PADDING := 24
SHRP_STATUSBAR_LEFT_PADDING := 24
SHRP_INTERNAL := /sdcard
SHRP_OTG := /usb_otg
TW_THEME := shrp_dark_portrait_hdpi
TW_SCREEN_DENSITY := 403
TW_DEFAULT_BRIGHTNESS := 1024
TW_FRAMERATE := 60
EOF

if [ -f "$board_config" ] && ! grep -Fq 'BoardConfigSHRP.mk' "$board_config"; then
  printf '\n# Boston SHRP dashboard overrides\n-include $(DEVICE_PATH)/BoardConfigSHRP.mk\n' >> "$board_config"
fi

echo "Configured Boston SHRP dashboard in ${shrp_config}"
