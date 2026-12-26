# Product config for Samsung SM-G9198 (philippe)
# OrangeFox R11.1 / fox_10.0 (Android 10) on twrp-10.0 omni minimal manifest

PRODUCT_RELEASE_NAME := philippe
DEVICE_PATH := device/samsung/philippe

$(call inherit-product, device/samsung/philippe/device.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)

# OrangeFox / Omni TWRP common config
$(call inherit-product, vendor/omni/config/common.mk)

PRODUCT_DEVICE := philippe
PRODUCT_NAME := omni_philippe
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-G9198
PRODUCT_MANUFACTURER := samsung
