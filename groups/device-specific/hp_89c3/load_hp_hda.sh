#!/vendor/bin/sh
set -e

module_dir="/vendor/lib/modules/$(uname -r)"
[ -r "$module_dir/modules.dep" ] || {
    echo "HP HDA: missing $module_dir/modules.dep" >&2
    exit 1
}

/vendor/bin/modprobe -v -d "$module_dir" snd-intel-dspcfg dsp_driver=1
for module in snd-dummy snd-hda-scodec-cs35l41-spi snd-hda-codec-realtek snd-hda-codec-hdmi snd-hda-intel; do
    /vendor/bin/modprobe -v -d "$module_dir" "$module"
done
