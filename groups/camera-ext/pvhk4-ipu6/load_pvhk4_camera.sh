#!/vendor/bin/sh

# Start after vendor_dlkm is mounted. Sensor probe can finish asynchronously.
load_pvhk4_camera_modules() {
    local modules module_dir module failed=""
    setprop vendor.modules.camera.status loading
    setprop vendor.modules.camera.error ""

    modules="$(getprop ro.vendor.boot.moduleslocation)"
    module_dir="$modules/$(uname -r)"
    if [ -z "$modules" ] || [ ! -r "$module_dir/modules.dep" ]; then
        setprop vendor.modules.camera.error modules.dep
        setprop vendor.modules.camera.status failed
        return 1
    fi

    # USBIO supplies the front camera. Still try the rear if the bridge fails.
    for module in usbio gpio-usbio i2c-usbio ipu-bridge \
            intel_skl_int3472_common intel_skl_int3472_discrete \
            intel-ipu6 intel-ipu6-isys ov8856 ov08x40; do
        if ! /vendor/bin/modprobe -d "$module_dir" "$module"; then
            failed="${failed:-$module}"
        fi
    done
    if [ -n "$failed" ]; then
        setprop vendor.modules.camera.error "$failed"
        setprop vendor.modules.camera.status failed
        return 1
    else
        setprop vendor.modules.camera.status loaded
    fi
}
load_pvhk4_camera_modules
