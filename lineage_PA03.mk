#
# Copyright (C) 2026 Woohyun Shin (sinu)
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

$(call inherit-product, device/alps/PA03/device.mk)

PRODUCT_NAME := lineage_PA03
PRODUCT_DEVICE := PA03
PRODUCT_BRAND := alps
PRODUCT_MODEL := PA03
PRODUCT_MANUFACTURER := alps

PRODUCT_CHARACTERISTICS := tablet

TARGET_SCREEN_WIDTH := 480
TARGET_SCREEN_HEIGHT := 640

# Drop telephony app packages
#PRODUCT_PACKAGES -= \
#    Dialer \
#    messaging
