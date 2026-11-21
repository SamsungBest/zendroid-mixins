# Discover only sensors backed by local kernel IIO devices.
PRODUCT_PACKAGES += android.hardware.sensors@aidl-service.intel
PRODUCT_COPY_FILES += $(LOCAL_PATH)/{{_extra_dir}}/load_sensor_modules.sh:$(TARGET_COPY_OUT_VENDOR)/bin/load_sensor_modules.sh
