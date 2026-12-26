#
# OrangeFox R11.1 (fox_10.0 / Android 10) build variables for SM-G9198 (philippe)
#

export TW_DEFAULT_LANGUAGE="zh_CN"
export LC_ALL="C"
export ALLOW_MISSING_DEPENDENCIES=true
export FOX_BUILD_DEVICE=philippe
export FOX_USE_TWRP_RECOVERY_IMAGE_BUILDER=1

# About page
export OF_MAINTAINER=philippe

# Severe size pressure: recovery partition is 32MiB and the stock kernel
# occupies ~24MiB before page alignment, so strip everything non-essential.
export FOX_EXTREME_SIZE_REDUCTION=1
export FOX_DELETE_AROMAFM=1
export FOX_EXCLUDE_NANO_EDITOR=1
export FOX_REMOVE_AAPT=1
export FOX_REMOVE_ZIP_BINARY=1
export FOX_REMOVE_BUSYBOX_BINARY=1

# Legacy device: no dynamic partitions, no A/B, no FBE
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION=0
export OF_USE_LZ4_COMPRESSION=0
export OF_SKIP_FBE_DECRYPTION=1
export OF_NO_RELOAD_AFTER_DECRYPTION=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export OF_FORCE_USE_RECOVERY_FSTAB=1
export FOX_RESET_SETTINGS=disabled

# Hardware
export OF_USE_GREEN_LED=0
export OF_FLASHLIGHT_ENABLE=0
export OF_SAMSUNG_DEVICE=1

# UI (768x1280)
export OF_SCREEN_H=1280
export OF_STATUS_H=40
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_ALLOW_DISABLE_NAVBAR=0
export OF_DEFAULT_TIMEZONE="TAIST-8;TAIDT"
export OF_QUICK_BACKUP_LIST="/boot;/system;/data;"
