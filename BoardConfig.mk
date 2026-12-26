# OrangeFox R11.1 (fox_10.0 / Android 10) device config for Samsung SM-G9198
# (philippe, msm8992). Boot parameters are taken from the stock recovery.img header.

DEVICE_PATH := device/samsung/philippe

# Minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# Architecture (arm64 + arm 32-bit, Cortex-A53)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a53

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a53

# Bootloader / platform
TARGET_NO_BOOTLOADER := true
TARGET_BOOTLOADER_BOARD_NAME := msm8992
TARGET_BOARD_PLATFORM := msm8992
TARGET_NO_RADIOIMAGE := true

# Dedicated recovery partition: 32MiB exactly (PHILIPPELTE_CHN_CMCC.pit)
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 33554432

# Kernel: prebuilt stock Image + stock QCDT (boot header v0, 3.10 kernel)
BOARD_KERNEL_IMAGE_NAME := Image
BOARD_BOOT_HEADER_VERSION := 0
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image

# Boot image layout (from stock recovery.img header; do not change)
BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_OFFSET := 0x00008000
BOARD_RAMDISK_OFFSET := 0x02200000
BOARD_KERNEL_TAGS_OFFSET := 0x02000000
BOARD_KERNEL_PAGESIZE := 4096
BOARD_KERNEL_CMDLINE := console=null androidboot.hardware=qcom user_debug=31 msm_rtb.filter=0x37 ehci-hcd.park=3 lpm_levels.sleep_disabled=1 boot_cpus=0-5 androidboot.bootdevice=f9824900.sdhci androidboot.selinux=permissive
BOARD_MKBOOTIMG_ARGS := --kernel_offset 0x00008000 --ramdisk_offset 0x02200000 --tags_offset 0x02000000 --board SYSMAGIC000 --dt $(DEVICE_PATH)/prebuilt/dt.img

# Recovery / fstab / filesystems
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/twrp.fstab
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USES_MKE2FS := true
BOARD_HAS_LARGE_FILESYSTEM := true

# Display (768x1280 XGA AMOLED, EA8061V)
TARGET_SCREEN_WIDTH := 768
TARGET_SCREEN_HEIGHT := 1280
TW_THEME := portrait_hdpi
TW_MAX_BRIGHTNESS := 255
TW_BRIGHTNESS_PATH := /sys/class/leds/lcd-backlight/brightness
TW_SCREEN_BLANK_ON_BOOT := true

# Crypto: stock uses FDE footer + hardware keymaster, unusable in TWRP
TW_INCLUDE_CRYPTO := false

# Misc
TW_EXCLUDE_TWRPAPP := true
TW_HAS_DOWNLOAD_MODE := true
