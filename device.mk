#
# Copyright (C) 2026 Woohyun Shin (sinu)
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := device/alps/PA03

# fstab (vendor + first-stage ramdisk)
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/fstab.mt6755:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.mt6755 \
    $(LOCAL_PATH)/fstab.mt6755:$(TARGET_COPY_OUT_RAMDISK)/fstab.mt6755

# expose root adb shell
PRODUCT_DEFAULT_PROPERTY_OVERRIDES += \
    ro.adb.secure=0 \
    persist.sys.usb.config=adb

# hook vendor tree
$(call inherit-product-if-exists, vendor/alps/PA03/PA03-vendor.mk)

# provide vndk/treble vendor?
PRODUCT_FULL_TREBLE_OVERRIDE := true

# Graphics HALs (built from tree)
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator@2.0-impl \
    android.hardware.graphics.allocator@2.0-service \
    android.hardware.graphics.mapper@2.0-impl \
    android.hardware.graphics.composer@2.1-impl \
    android.hardware.graphics.composer@2.1-service \
    libhwc2on1adapter \
    libhwc2onfbadapter

# Memtrack HAL (AOSP impl + service, loads stock memtrack.mt6750.so)
PRODUCT_PACKAGES += \
    android.hardware.memtrack@1.0-impl \
    android.hardware.memtrack@1.0-service

# Misc. missing HALs
PRODUCT_PACKAGES += \
    android.hardware.health@2.0-service \
    android.hardware.keymaster@3.0-impl \
    android.hardware.keymaster@3.0-service \
    android.hardware.gatekeeper@1.0-impl \
    android.hardware.gatekeeper@1.0-service \
    android.hardware.thermal@1.0-impl \
    android.hardware.thermal@1.0-service \
    android.hardware.vibrator@1.0-impl \
    android.hardware.vibrator@1.0-service

# Fix gatekeeper hanging
PRODUCT_PACKAGES += \
    gatekeeper.default

# Audio/camera support libs that stock vendor blobs link against
PRODUCT_PACKAGES += \
    android.hardware.audio.common-util.vendor \
    android.hardware.audio.common@5.0-util.vendor \
    libalsautils \
    libtinycompress \
    libtinyxml \
    libnbaio_mono \
    libsensorndkbridge

PRODUCT_PACKAGES += \
    android.hardware.audio.effect@5.0-impl \
    libeffects \
    libeffectsconfig

# Wi-Fi supplicant/hostapd
PRODUCT_PACKAGES += \
    wpa_supplicant \
    hostapd
PRODUCT_PROPERTY_OVERRIDES += ro.vendor.wlan.gen=gen2

# Device package overlay
DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay

# Exclude unavailable features
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/permissions/unavailable_features.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/unavailable_features.xml

# BT audio
PRODUCT_PACKAGES += audio.bluetooth.default

# FM radio app and stub
PRODUCT_PACKAGES += FMRadio \
    libfmcust

# Fix FM radio /dev/fm ownership problem
PRODUCT_COPY_FILES += \
    device/alps/PA03/init.pa03_fm.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.pa03_fm.rc

# Fix hw video enc/dec ownership problem
PRODUCT_COPY_FILES += \
    device/alps/PA03/init.pa03_media.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.pa03_media.rc
