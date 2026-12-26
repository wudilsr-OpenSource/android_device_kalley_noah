#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

LOCAL_PATH := $(call my-dir)

ifeq ($(TARGET_DEVICE), noah)
include $(call all-subdir-makefiles,$(LOCAL_PATH))

# Match crDroid's 450:720 canvas-to-screen ratio on the 384px panel.
$(TARGET_OUT_INTERMEDIATES)/noah_bootanimation/bootanimation.zip: vendor/addons/prebuilt/bootanimation/bootanimation.tar vendor/addons/prebuilt/bootanimation/desc.txt $(SOONG_ZIP)
	@rm -rf $(dir $@)frames
	@mkdir -p $(dir $@)frames
	$(hide) tar xf $< -C $(dir $@)frames
	$(hide) echo "240 240 30" > $(dir $@)frames/desc.txt
	$(hide) cat vendor/addons/prebuilt/bootanimation/desc.txt >> $(dir $@)frames/desc.txt
	$(hide) $(SOONG_ZIP) -L 0 -o $@ -C $(dir $@)frames -D $(dir $@)frames

NOAH_VENDOR_SYMLINKS := \
    $(TARGET_OUT_VENDOR)/lib/libdpframework.so \
    $(TARGET_OUT_VENDOR)/lib/libmtk_drvb.so \
    $(TARGET_OUT_VENDOR)/lib/libpq_prot.so \
    $(TARGET_OUT_VENDOR)/lib64/libdpframework.so \
    $(TARGET_OUT_VENDOR)/lib64/libmtk_drvb.so \
    $(TARGET_OUT_VENDOR)/lib64/libpq_prot.so \
    $(TARGET_OUT_VENDOR)/lib/hw/gatekeeper.default.so \
    $(TARGET_OUT_VENDOR)/lib64/hw/gatekeeper.default.so

$(TARGET_OUT_VENDOR)/lib/libdpframework.so: $(TARGET_OUT_VENDOR)/lib/$(TARGET_BOARD_PLATFORM)/libdpframework.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf $(TARGET_BOARD_PLATFORM)/libdpframework.so $@

$(TARGET_OUT_VENDOR)/lib/libmtk_drvb.so: $(TARGET_OUT_VENDOR)/lib/$(TARGET_BOARD_PLATFORM)/libmtk_drvb.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf $(TARGET_BOARD_PLATFORM)/libmtk_drvb.so $@

$(TARGET_OUT_VENDOR)/lib/libpq_prot.so: $(TARGET_OUT_VENDOR)/lib/$(TARGET_BOARD_PLATFORM)/libpq_prot.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf $(TARGET_BOARD_PLATFORM)/libpq_prot.so $@

$(TARGET_OUT_VENDOR)/lib64/libdpframework.so: $(TARGET_OUT_VENDOR)/lib64/$(TARGET_BOARD_PLATFORM)/libdpframework.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf $(TARGET_BOARD_PLATFORM)/libdpframework.so $@

$(TARGET_OUT_VENDOR)/lib64/libmtk_drvb.so: $(TARGET_OUT_VENDOR)/lib64/$(TARGET_BOARD_PLATFORM)/libmtk_drvb.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf $(TARGET_BOARD_PLATFORM)/libmtk_drvb.so $@

$(TARGET_OUT_VENDOR)/lib64/libpq_prot.so: $(TARGET_OUT_VENDOR)/lib64/$(TARGET_BOARD_PLATFORM)/libpq_prot.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf $(TARGET_BOARD_PLATFORM)/libpq_prot.so $@

$(TARGET_OUT_VENDOR)/lib/hw/gatekeeper.default.so: $(TARGET_OUT_VENDOR)/lib/hw/libSoftGatekeeper.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf libSoftGatekeeper.so $@

$(TARGET_OUT_VENDOR)/lib64/hw/gatekeeper.default.so: $(TARGET_OUT_VENDOR)/lib64/hw/libSoftGatekeeper.so
	@mkdir -p $(dir $@)
	$(hide) ln -sf libSoftGatekeeper.so $@

ALL_DEFAULT_INSTALLED_MODULES += $(NOAH_VENDOR_SYMLINKS)
endif
