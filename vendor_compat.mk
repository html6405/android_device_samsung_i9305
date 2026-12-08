# SPDX-License-Identifier: Apache-2.0

_i9305_vendor_compat_local_path := $(LOCAL_PATH)
LOCAL_PATH := vendor/samsung/i9305
DEVICE_PACKAGE_OVERLAYS += vendor/samsung/i9305/overlay
include vendor/samsung/i9305/i9305-vendor-blobs.mk

# Only the generated Samsung RIL may install at vendor/lib/libsec-ril.so.
PRODUCT_COPY_FILES := $(filter-out %:vendor/lib/libsec-ril.so,$(PRODUCT_COPY_FILES))

LOCAL_PATH := $(_i9305_vendor_compat_local_path)
_i9305_vendor_compat_local_path :=

PRODUCT_PACKAGES += exynos_qcom_libsec_ril_compat smdk4412_libcutils_compat
