DEVICE_PACKAGE_OVERLAYS += ${TARGET_DEVICE_DIR}/overlay

BOARD_KERNEL_CMDLINE += \
	no_timer_check \
	noxsaves \
	reboot_panic=p,w \
	i915.hpd_sense_invert=0x7 \
	intel_iommu=off \
	i915.enable_pvmmio=0 \
	loop.max_part=7

# AVF: Set hypervisor properties in bootconfig for VirtualizationService.
# Configurable via ENABLE_AVF (default: enabled). Mutually exclusive with Trusty.
ENABLE_AVF ?= true
ifeq ($(ENABLE_AVF),true)
ifeq ($(BOOTCONFIG_ENABLE), true)
BOARD_BOOTCONFIG += androidboot.hypervisor.vm.supported=1
BOARD_BOOTCONFIG += androidboot.hypervisor.protected_vm.supported=0
BOARD_BOOTCONFIG += androidboot.hypervisor.version=kvm
endif
endif

BOARD_FLASHFILES += ${TARGET_DEVICE_DIR}/bldr_utils.img:bldr_utils.img
BOARD_FLASHFILES += $(PRODUCT_OUT)/LICENSE
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/start_flash_usb.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/auto_switch_pt_usb_vms.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/findall.py
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/setup_host.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/ai_raw_tensor.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/setup_ai_dispatcher.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/sof_audio/configure_sof.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/cam_sharing/0001-Netlink-sync.patch
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/cam_sharing/IntelCameraService
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/cam_sharing/virtualcamera.service
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/setup_cam_sharing.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/setup_audio_host.sh
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/guest_pm_control
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/thermald.service
BOARD_FLASHFILES += $(PRODUCT_OUT)/scripts/rpmb_dev

# for USB OTG WA
BOARD_SEPOLICY_DIRS += $(INTEL_PATH_SEPOLICY)/bxt_usb

# i915_async
BOARD_SEPOLICY_DIRS += $(INTEL_PATH_SEPOLICY)/i915_async

#add vendor property
BOARD_SEPOLICY_DIRS += device/intel/sepolicy/vendor/

#add hwid policy
BOARD_SEPOLICY_DIRS += $(INTEL_PATH_SEPOLICY)/hw_id

#add 89c3 hda properties
BOARD_SEPOLICY_DIRS += $(TARGET_DEVICE_DIR)/hda_sepolicy
TARGET_FS_CONFIG_GEN += $(TARGET_DEVICE_DIR)/hda_filesystem_config/config.fs

TARGET_USES_HWC2 := true
BOARD_USES_GENERIC_AUDIO := false

# add 89c3 audio configurations
DEVICE_MANIFEST_FILE := ${TARGET_DEVICE_DIR}/manifest.xml
DEVICE_MATRIX_FILE   := ${TARGET_DEVICE_DIR}/compatibility_matrix.xml
DEVICE_FRAMEWORK_MANIFEST_FILE := ${TARGET_DEVICE_DIR}/framework_manifest.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE := ${TARGET_DEVICE_DIR}/framework_compatibility_matrix.xml
BUILD_BROKEN_USES_BUILD_HOST_STATIC_LIBRARY := true
BUILD_BROKEN_USES_BUILD_HOST_SHARED_LIBRARY := true
BUILD_BROKEN_USES_BUILD_HOST_EXECUTABLE := true
BUILD_BROKEN_USES_BUILD_COPY_HEADERS := true
