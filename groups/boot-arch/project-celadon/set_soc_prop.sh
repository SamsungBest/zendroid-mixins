#!/vendor/bin/sh

MODEL_NAME=$(/vendor/bin/grep -im 1 '^model name[[:space:]]*:' /proc/cpuinfo |
    /vendor/bin/sed -e 's/^[^:]*:[[:space:]]*//' -e 's/@.*//' -e 's/[[:space:]]*$//')
/vendor/bin/setprop vendor.cpu.model_name "${MODEL_NAME:-unknown}"

CPU_VENDOR=$(/vendor/bin/grep -m 1 '^vendor_id[[:space:]]*:' /proc/cpuinfo |
    /vendor/bin/sed -e 's/^[^:]*:[[:space:]]*//' -e 's/[[:space:]]*$//')
case "$CPU_VENDOR" in
    GenuineIntel) CPU_VENDOR=Intel ;;
    AuthenticAMD) CPU_VENDOR=AMD ;;
esac

if [ -n "$CPU_VENDOR" ]; then
    /vendor/bin/setprop vendor.cpu.manufacturer "$CPU_VENDOR"
fi
