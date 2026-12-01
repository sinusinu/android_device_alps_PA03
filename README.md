# Unofficial LineageOS 17.1 device tree for Famue PA03

This repository contains a device tree used to build LineageOS 17.1 for Famue PA03.

For flashable images, check out the releases page.

## Device specifications

| Feature | Specification |
| --- | --- |
| Chipset | MediaTek MT6750 |
| Memory | 2 GB LPDDR3 |
| Storage | 16 GB |
| Display | 480x640, 2.83 inches |
| Camera | - |
| Shipped Android Version | 10 |

## Device picture

![PA03](images/pa03.jpg)

## Status

Working:
- Wi-Fi
- Accelerometer
- Battery level
- Built-in speaker
- Built-in microphone
- Headphone jack
- Bluetooth audio
- FM Radio

Not working:
- `scrcpy` (and possibly Cast) - probably means no HW accelerated video encoding?
- Other things I've probably missed

Won't fix:
- SELinux
- Camera: Mine doesn't have one. ROM not tested with variant with a camera.

## Build

Assuming you've synced LineageOS 17.1 repo, and placed this repo on `device/alps/PA03`:

```
breakfast PA03 userdebug
# extract proprietary blobs here, look below
mka bacon
```

## Proprietary blobs

To build, you need proprietary blobs extracted from the stock firmware.

Extract the `vendor` partition using `mtkclient`, mount it somewhere, and run `extract-files.sh <path>`. Script expects files to be located as `<path>/vendor/...`.

## Build troubleshooting

### tinycompress

If you encounter an error that goes something like this while building: `FAILED: out/soong/.intermediates/vendor/lineage/build/soong/generated_kernel_includes/gen/.dummy_dep`.

Try applying the patch below.

```diff
--- a/external/tinycompress/Android.bp
+++ b/external/tinycompress/Android.bp
@@ -16,9 +16,6 @@ cc_library_shared {
     shared_libs: [
         "libcutils",
         "libutils",
-    ],
-    header_libs: [
-        "generated_kernel_headers",
     ],
     product_variables: {
         lineage: {
```

### Use stock Wi-Fi module

Since this tree uses stock firmware's Wi-Fi module blob directly, LineageOS's Wi-Fi module must be stashed to avoid conflict.

```diff
--- a/frameworks/opt/net/wifi/libwifi_hal/Android.mk
+++ b/frameworks/opt/net/wifi/libwifi_hal/Android.mk
@@ -112,6 +112,9 @@
 # ============================================================
 include $(CLEAR_VARS)
 LOCAL_MODULE := libwifi-hal
+ifeq ($(TARGET_USES_STOCK_WIFI_HAL),true)
+LOCAL_MODULE_RELATIVE_PATH := unused
+endif
 LOCAL_PROPRIETARY_MODULE := true
 LOCAL_CFLAGS := $(wifi_hal_cflags)
 LOCAL_C_INCLUDES := $(LOCAL_PATH)/include
```

### Use stock Bluetooth audio module

Same as above.

```diff
--- a/system/bt/audio_bluetooth_hw/Android.bp
+++ b/system/bt/audio_bluetooth_hw/Android.bp
@@ -4,6 +4,7 @@
     name: "audio.bluetooth.default",
     relative_install_path: "hw",
     proprietary: true,
+    stem: "audio.bluetooth.unused",
     srcs: [
         "audio_bluetooth_hw.cc",
         "stream_apis.cc",
```

### FMRadio: suppress `-Werror` errors on building `libfmjni`

```diff
--- a/packages/apps/FMRadio/jni/fmr/Android.mk
+++ b/packages/apps/FMRadio/jni/fmr/Android.mk
@@ -38,6 +38,8 @@
 LOCAL_MODULE := libfmjni
 LOCAL_MODULE_TAGS := optional

+LOCAL_CFLAGS += -Wno-error -Wno-unused-parameter -Wno-unused-variable
+
 include $(BUILD_SHARED_LIBRARY)

 endif # BOARD_HAVE_SLSI_FM
```

## AI usage disclosure

This device tree is built with partial assist from LLM.

All works are manually examined and applied by myself. I hate agents.

## License

Apache-2.0
