KERNEL_VIRT_DIFFCONFIG = $(wildcard $(KERNEL_CONFIG_PATH)/virt_diffconfig)
KERNEL_DIFFCONFIG += $(KERNEL_VIRT_DIFFCONFIG)
KERNEL_CAAS_DIFFCONFIG = $(wildcard $(KERNEL_CONFIG_PATH)/caas_diffconfig)
KERNEL_DIFFCONFIG += $(KERNEL_CAAS_DIFFCONFIG)

# AVF Layer 1 (kernel-level gating). When ENABLE_AVF=false, append a diffconfig
# that unsets CONFIG_KVM so the built kernel has no /dev/kvm and cannot launch
# VMs. This makes ENABLE_AVF=false disable AVF at the KERNEL level, not just in
# userspace. Appended last so it overrides CONFIG_KVM=y from the base defconfig.
# Mutually exclusive with Trusty (IKGT), which blocks KVM at the hypervisor level.
ENABLE_AVF ?= true
ifeq ($(ENABLE_AVF),false)
KERNEL_AVF_DISABLE_DIFFCONFIG = $(wildcard $(KERNEL_CONFIG_PATH)/avf_disable_diffconfig)
KERNEL_DIFFCONFIG += $(KERNEL_AVF_DISABLE_DIFFCONFIG)
endif

ifeq ($(LOCAL_KERNEL_SRC),kernel/linux-intel-lts2024)
KERNEL_HP_89C3_DIFFCONFIG := $(TARGET_DEVICE_DIR)/hp_89c3_diffconfig
KERNEL_DIFFCONFIG += $(KERNEL_HP_89C3_DIFFCONFIG)
$(KERNEL_CONFIG): $(KERNEL_HP_89C3_DIFFCONFIG)
endif

# Specify /dev/mmcblk0 size here
BOARD_MMC_SIZE = 15335424K

LOCAL_CLANG_PATH = $(CLANG_PREBUILTS_PATH)/host/$(HOST_OS)-x86/$(KERNEL_CLANG_VERSION)/bin

LOCAL_MAKE:= \
        PATH="$(LOCAL_CLANG_PATH):$(PWD)/prebuilts/gcc/linux-x86/host/x86_64-linux-glibc2.17-4.8/x86_64-linux/bin:$$PATH" \
	$(PWD)/prebuilts/build-tools/linux-x86/bin/make

#.PHONY: vinput-manager
#vinput-manager:
#	cd device/intel/civ/host/virtual-input-manager && $(LOCAL_MAKE)
#	cp device/intel/civ/host/virtual-input-manager/vinput-manager $(PRODUCT_OUT)/scripts/
#	cp device/intel/civ/host/virtual-input-manager/sendkey $(PRODUCT_OUT)/scripts/

#.PHONY: em-host-utilities
#em-host-utilities:
#	mkdir -p $(PRODUCT_OUT)/scripts/
#	cd device/intel/civ/host/backend/battery/vm_battery_utility && $(LOCAL_MAKE)
#	cp device/intel/civ/host/backend/battery/vm_battery_utility/batsys $(PRODUCT_OUT)/scripts/
#	cd device/intel/civ/host/backend/thermal/vm_thermal_utility && $(LOCAL_MAKE)
#	cp device/intel/civ/host/backend/thermal/vm_thermal_utility/thermsys $(PRODUCT_OUT)/scripts/

#.PHONY: host-pkg
#host-pkg: em-host-utilities vinput-manager
