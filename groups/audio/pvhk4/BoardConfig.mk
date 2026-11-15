BOARD_USES_ALSA_AUDIO := true
BOARD_USES_TINY_ALSA_AUDIO := true
BOARD_USES_GENERIC_AUDIO ?= false
USE_CUSTOM_PARAMETER_FRAMEWORK := false
ifneq ($(BOARD_USES_GENERIC_AUDIO), true)
# Audio HAL selection Flag default setting.
#  INTEL_AUDIO_HAL:= audio     -> baseline HAL
#  INTEL_AUDIO_HAL:= audio_pfw -> PFW-based HAL
INTEL_AUDIO_HAL := audio
else
INTEL_AUDIO_HAL := stub
endif

BOARD_SEPOLICY_DIRS += $(INTEL_PATH_SEPOLICY)/audio

# Reuse the existing load_modules domain for this product's audio loader.
BOARD_SEPOLICY_DIRS += $(TARGET_DEVICE_DIR)/audio/sepolicy
TARGET_FS_CONFIG_GEN += $(TARGET_DEVICE_DIR)/audio/filesystem_config/config.fs

# Keep SOF selected even if another dependency first requests dspcfg.
BOARD_KERNEL_CMDLINE += snd_intel_dspcfg.dsp_driver=3

# Use XML audio policy configuration file
USE_XML_AUDIO_POLICY_CONF := 1
# Use configurable audio policy
USE_CONFIGURABLE_AUDIO_POLICY := 0

# Use Baseline Legacy Audio HAL
USE_LEGACY_BASELINE_AUDIO_HAL := true
