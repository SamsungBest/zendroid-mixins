# Location HAL vendor modules
PRODUCT_PACKAGES += \
    vendor.intel.location.hal

# Location control service (AIDL Java bindings)
PRODUCT_PACKAGES += \
    vendor.intel.location-V1-java

# SELinux policy
PRODUCT_PACKAGES += \
    vendor_hal_location_sepolicy
{{#test_app}}

# Location control test app prebuilt (privileged; lands in /system/priv-app)
PRODUCT_PACKAGES += \
    LocationControlTestPrebuilt

# Privapp-permissions allowlist — must be on the same partition as the APK
# (privileged: true without vendor:/product_specific: → /system/priv-app)
# ro.control_privapp_permissions=enforce on user builds will strip
# signature|privileged permissions unless an allowlist XML is present here.
PRODUCT_COPY_FILES += \
    vendor/intel/external/apps/LocationControlTest/privapp-permissions-com.android.locationcontroltest.xml:system/etc/permissions/privapp-permissions-com.android.locationcontroltest.xml
{{/test_app}}
