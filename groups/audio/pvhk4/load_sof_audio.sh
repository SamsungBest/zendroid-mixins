#!/vendor/bin/sh

# These properties report module loading, not completion of device probing.
setprop vendor.modules.sof.status loading
setprop vendor.modules.sof.error ""

fail() {
    setprop vendor.modules.sof.error "$1"
    setprop vendor.modules.sof.status failed
    echo "Dell SOF module loading failed: $1" >&2
    exit 1
}

module_root="$(getprop ro.vendor.boot.moduleslocation)"
[ -n "$module_root" ] || fail missing_modules_location
module_dir="$module_root/$(uname -r)"
[ -r "$module_dir/modules.dep" ] || fail missing_modules_dep
[ -x /vendor/bin/modprobe ] || fail missing_modprobe

load_module() {
    /vendor/bin/modprobe -v -d "$module_dir" "$@" || fail "$1"
}

# Select SOF before loading any driver that can depend on DSP configuration.
load_module snd-intel-dspcfg dsp_driver=3

# The SoundWire machine can also expose the Intel display-audio codec.
load_module snd-hda-codec-hdmi

# RT713/RT1713 are supported by the RT712 SDCA drivers in this kernel.
load_module snd-soc-rt712-sdca
load_module snd-soc-rt712-sdca-dmic
load_module snd-soc-rt1318-sdw
load_module snd-soc-sof-sdw
load_module snd-sof-pci-intel-mtl

setprop vendor.modules.sof.status loaded
