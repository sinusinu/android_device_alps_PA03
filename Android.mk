#
# Copyright (C) 2026 Woohyun Shin (sinu)
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE),PA03)
include $(call all-makefiles-under,$(LOCAL_PATH))
endif
