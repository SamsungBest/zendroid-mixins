#!/vendor/bin/sh
# Simple auto-provisioning script
# Runs once on first boot after flash

# Check if already done
if [ "$(getprop persist.vendor.attestation.done)" = "1" ]; then
    exit 0
fi

# Read device properties
BRAND=$(getprop ro.product.brand)
DEVICE=$(getprop ro.product.device)
PRODUCT=$(getprop ro.product.name)
MANUFACTURER=$(getprop ro.product.manufacturer)
MODEL=$(getprop ro.product.model)
SERIAL=$(getprop ro.serialno)

# Provision
/vendor/bin/trusty_keymaster_set_attestation_ids \
    --brand "$BRAND" \
    --device "$DEVICE" \
    --product "$PRODUCT" \
    --manufacturer "$MANUFACTURER" \
    --model "$MODEL" \
    --serial "$SERIAL"

# Mark as done if successful
if [ $? -eq 0 ]; then
    setprop persist.vendor.attestation.done 1
fi
