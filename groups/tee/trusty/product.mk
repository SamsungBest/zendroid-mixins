
PRODUCT_PACKAGES += \
	libtrusty \
	storageproxyd \
	libinteltrustystorage \
	libinteltrustystorageinterface \
	android.hardware.gatekeeper-service.trusty \
	android.hardware.security.keymint-service.rust.trusty \
	trusty_keymaster_set_attestation_ids \
	keybox_provisioning \
	RemoteProvisioner \
	rpmb_dev

PRODUCT_PACKAGES_DEBUG += \
	intel-secure-storage-unit-test \
	gatekeeper-unit-tests \
	libscrypt_static \
	scrypt_test \
	RemoteProvisionerUnitTests \
	libkeymint_remote_prov_support_test

PRODUCT_PROPERTY_OVERRIDES += \
	ro.hardware.gatekeeper=trusty \
	ro.hardware.keystore=trusty

PRODUCT_COPY_FILES += \
	frameworks/native/data/etc/android.hardware.keystore.app_attest_key.xml:vendor/etc/permissions/android.hardware.keystore.app_attest_key.xml \
	$(LOCAL_PATH)/{{_extra_dir}}/auto_provision_attestation.sh:$(TARGET_COPY_OUT_VENDOR)/bin/auto_provision_attestation.sh

