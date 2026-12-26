LOCAL_PATH := device/samsung/philippe

# Stock device is Android 5.1 (API 22); no Treble/VNDK
PRODUCT_SHIPPING_API_LEVEL := 22

# Keep the recovery ramdisk small: recovery partition is only 32MiB
TW_EXCLUDE_APEX := true
