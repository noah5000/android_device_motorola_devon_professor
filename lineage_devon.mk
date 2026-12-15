#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device
$(call inherit-product, device/motorola/devon/device.mk)

# Axion flags (must be set before inheriting lineage common)
TARGET_DISABLE_EPPE := true

# Inherit some common axion stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_devon
PRODUCT_DEVICE := devon
PRODUCT_BRAND := motorola
PRODUCT_MODEL := moto g32
PRODUCT_MANUFACTURER := motorola

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="devon_g-user 13 T2SNS33.73-22-3-19 565799-307aa release-keys" \
    BuildFingerprint=motorola/devon_g/devon:13/T2SNS33.73-22-3-19/565799-307aa:user/release-keys \
    DeviceProduct=devon_g

AXION_MAINTAINER := Hades
AXION_PROCESSOR := Snapdragon_680

AXION_CAMERA_REAR_INFO := 50,8,2
AXION_CAMERA_FRONT_INFO := 16
TARGET_INCLUDE_AXFX := true

# safely disable libperfmgr without breaking boot (set to true)
TARGET_DISABLES_LIBPERF ?= true

# High Brightness Mode (HBM)
HBM_SUPPORTED := false
HBM_NODE := /sys/class/backlight/panel0-backlight/hbm_mode

# doze flags
# for devices with doze/sensor related issues 
TARGET_NEEDS_DOZE_FIX := false


# Camera information (multiple sensors supported)
AXION_CAMERA_REAR_INFO := 50
AXION_CAMERA_FRONT_INFO := 8

PRODUCT_SYSTEM_PROPERTIES += \
    ro.product.marketname=moto g32 \
    ro.infinity.soc=Snapdragon 680 \
    ro.infinity.camera=50MP + 8MP + 2MP
