INITBOOT_ENABLE := false

# disable debug boot image for GSI testing
# For Generic Kernel Image (GKI) using devices that have a vendor_boot partition,
# boot-debug.img mustn't be flashed, as the boot partition must be flashed with
# a certified GKI image. Instead vendor_boot-debug.img should be flashed
# onto the vendor_boot partition in order to facilitate debug ramdisk.
#
# Security: Only build boot-debug.img for eng/userdebug builds.
# Production user builds must NOT contain debug boot images as they weaken
# SELinux enforcement, enable ADB root, and may bypass dm-verity.
# Reference: Android 16 CDD Section 9.10 (Device Integrity)
ifneq ($(TARGET_BUILD_VARIANT),user)
PRODUCT_BUILD_DEBUG_BOOT_IMAGE := true
else
PRODUCT_BUILD_DEBUG_BOOT_IMAGE := false
endif
