# PVHK4 internal IPU6 cameras plus the existing USB external provider.
PRODUCT_SOONG_NAMESPACES += device/intel/project-celadon/pvhk4-camera
PRODUCT_PACKAGES += android.hardware.camera.provider-V1-external-service \
                    vendor.pvhk4.camera-service \
                    toolbox_vendor

PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/{{_extra_dir}}/load_pvhk4_camera.sh:$(TARGET_COPY_OUT_VENDOR)/bin/load_pvhk4_camera.sh \
    $(LOCAL_PATH)/{{_extra_dir}}/external_camera_config.xml:vendor/etc/external_camera_config.xml \
    frameworks/native/data/etc/android.hardware.camera.external.xml:vendor/etc/permissions/android.hardware.camera.external.xml

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.camera.xml:vendor/etc/permissions/android.hardware.camera.xml \
    frameworks/native/data/etc/android.hardware.camera.front.xml:vendor/etc/permissions/android.hardware.camera.front.xml
