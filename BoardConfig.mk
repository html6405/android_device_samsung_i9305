#
# Copyright (C) 2013 The CyanogenMod Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

# This variable is set first, so it can be overridden
# by BoardConfigVendor.mk

-include device/samsung/smdk4412-common/BoardCommonConfig.mk
-include device/samsung/smdk4412-qcom-common/BoardCommonConfig.mk

# First-stage RADIO and late TOMBSTONES mounts need real mount points.
BOARD_ROOT_EXTRA_FOLDERS += firmware tombstones
BOARD_ROOT_EXTRA_SYMLINKS := $(filter-out /data/tombstones:/tombstones,$(BOARD_ROOT_EXTRA_SYMLINKS))
BOARD_SEPOLICY_M4DEFS += target_exynos4_partition_layout=i9305

LOCAL_PATH := device/samsung/i9305

TARGET_SPECIFIC_HEADER_PATH += $(LOCAL_PATH)/include

# Bluetooth
BOARD_BLUETOOTH_BDROID_BUILDCFG_INCLUDE_DIR := $(LOCAL_PATH)/bluetooth

# Camera
BOARD_GLOBAL_CFLAGS += -DCAMERA_WITH_CITYID_PARAM

# Graphics
TARGET_REQUIRES_SYNCHRONOUS_SETSURFACE := true

# Kernel
TARGET_KERNEL_SOURCE := kernel/samsung/smdk4412
TARGET_KERNEL_CONFIG := lineageos_i9305_defconfig
BOARD_KERNEL_CMDLINE := $(filter-out console=%,$(BOARD_KERNEL_CMDLINE)) console=null

# Cache
BOARD_CACHEIMAGE_PARTITION_SIZE :=104857600
BOARD_CACHEIMAGE_FILE_SYSTEM_TYPE := ext4

# Vendor
BOARD_VENDORIMAGE_PARTITION_SIZE := 587202560

# Recovery
TARGET_RECOVERY_FSTAB := device/samsung/i9305/rootdir/fstab.smdk4x12
RECOVERY_FSTAB_VERSION := 2
TARGET_RECOVERY_DENSITY := mdpi

# RIL
BOARD_PROVIDES_LIBRIL := true
BOARD_MODEM_TYPE := mdm9x35

# assert
TARGET_OTA_ASSERT_DEVICE := m3,m3xx,i9305,GT-I9305

# inherit from the proprietary version
-include vendor/samsung/i9305/BoardConfigVendor.mk

# Init
ifneq ($(WITH_TWRP), true)
TARGET_INIT_VENDOR_LIB := libinit_i9305
endif

# Selinux
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/vendor
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/private
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/i9305/selinux/vendor
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += device/samsung/i9305/selinux/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/samsung/i9305/selinux/private

# Complete block images already include the first-stage mount directories.
TARGET_RELEASETOOLS_EXTENSIONS := device/samsung/i9305/releasetools

# Keep the new controller interface policy scoped to I9305.
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/i9305/selinux/dt2w/vendor

# Shared modem observer is opt-in and keeps public property types visible to RIL.
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/modem-transport/public
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/modem-transport/private
BOARD_VENDOR_SEPOLICY_DIRS += device/samsung/smdk4412-qcom-common/selinux/modem-transport/vendor
