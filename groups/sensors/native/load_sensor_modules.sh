#!/vendor/bin/sh
# Android libmodprobe needs the directory containing modules.dep for this kernel.
sensor_modules=/vendor/lib/modules/$(uname -r)
[ -f "$sensor_modules/modules.dep" ] || sensor_modules=/vendor/lib/modules

# Order matters: intel-ishtp-hid is an ISHTP client driver and only registers
# successfully after intel-ish-ipc has brought up the ISH PCI client devices.
# Loading it earlier fails with -ENODEV; because this runs right before the
# sensors HAL starts, that failure silently leaves the HAL with zero sensors.
for sensor_module in intel-ishtp hid-sensor-hub hid-sensor-iio-common hid-sensor-trigger \
        hid-sensor-accel-3d hid-sensor-gyro-3d hid-sensor-als hid-sensor-magn-3d \
        hid-sensor-incl-3d intel-ish-ipc intel-ishtp-hid; do
    if [ -f "$sensor_modules/$sensor_module.ko" ] || \
            find "$sensor_modules/kernel" -name "$sensor_module.ko" 2>/dev/null | read sensor_path; then
        modprobe -d "$sensor_modules" "$sensor_module"
    fi
done

# ISH HID enumeration can finish slightly after the PCI driver returns.
# Give the HAL something to enumerate instead of starting with an empty list.
for i in 1 2 3 4 5 6; do
    [ -e /sys/bus/iio/devices/iio:device0 ] && break
    sleep 0.5
done
