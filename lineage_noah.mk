#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from noah device
$(call inherit-product, device/kalley/noah/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_DEVICE := noah
PRODUCT_NAME := lineage_noah
PRODUCT_BRAND := S17_Pro_mini
PRODUCT_MODEL := 2025418
PRODUCT_MANUFACTURER := S17_Pro_mini

PRODUCT_GMS_CLIENTID_BASE := android-Kalley

# Stock build.prop files (system, system_ext, vendor, odm) all report
# brand/device/name/manufacturer = "S17_Pro_mini" and model = "2025418".
PRODUCT_BUILD_PROP_OVERRIDES += \
    TARGET_DEVICE=S17_Pro_mini \
    TARGET_PRODUCT=S17_Pro_mini \
    PRIVATE_BUILD_DESC="full_tb8768p1_64_bsp-user 12 SP1A.210812.016 1773390029 release-keys"

BUILD_FINGERPRINT := Kalley/Silver_Max_Pro_2/Silver_Max_Pro_2:12/SP1A.210812.016/1655432465:user/release-keys
