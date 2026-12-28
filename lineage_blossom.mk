#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/blossom/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Malloc
PRODUCT_DISABLE_SCUDO := true

scr_resolution := 720

PRODUCT_NAME := lineage_blossom
PRODUCT_DEVICE := blossom
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_BRAND := Redmi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

AVIUM_MAINTAINER := kitsune | キツネ
AVIUM_VERSION_APPEND_TIME_OF_DAY := true
AVIUM_SETTINGS_SOC_MODEL_NAME := MediaTek Potato G25
AVIUM_SETTINGS_DEVICE_CODENAME := Xiaomi Blossom
WITH_GMS := false
AVIUM_FORCE_SET_FAKE_PROP := true

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=Xiaomi/blossom/blossom:17/CP4A.261205.010/eng.fiyuu:userdebug/release-keys
