# Dell Latitude 7350 audio bring-up

This mixin selects the SOF IPC4 / SoundWire path for PVHK4. The firmware is
stored in the device-specific mixin, generated into the product firmware directory,
and packaged from $(TARGET_DEVICE_DIR)/firmware. Source hashes and redistribution
materials are generated alongside the product configuration.
The AIDL primary HAL includes a PVHK4-specific route for the actual SOF card.
Module loading alone does not establish sound.

- init.rc starts load_sof_audio.sh once after vendor/vendor_dlkm are mounted.
- files.spec copies the loader, SELinux labels and file permissions into the
  generated product directory. Edit these sources rather than generated copies.
- The loader reuses the existing load_modules domain and reports
  vendor.modules.sof.status=loading/loaded/failed. On failure,
  vendor.modules.sof.error names the missing requirement or failed module.
- dsp_driver=3 is supplied both as a module option and in the Dell boot command
  line, so loading dspcfg through another dependency also selects SOF.
- No dummy sound card or older-platform PCI controller is loaded by this mixin.

After building a matching kernel and vendor_dlkm, check the loader properties,
/sys/module/snd_intel_dspcfg/parameters/dsp_driver, /proc/asound/cards,
/proc/asound/pcm, SoundWire driver bindings, and SOF firmware/topology logs.
Then inspect tinymix controls before testing playback or recording. A loaded
status means the module commands returned successfully, not that probes completed.

## Latitude 7350 hardware findings (2026-11-13)

The card ID is `sofsoundwire` (mixer name `sof-soundwire`), not `PCH`.
The measured PCM map is jack playback 0, jack capture 1, speaker playback 2,
amplifier feedback capture 3, internal microphone capture 4, and HDMI playback
5/6/7. The RT713 codec/DMIC is served by the RT712 SDCA kernel drivers.

`hardware/interfaces/audio/aidl/default/primary/StreamPrimary.cpp` selects the
speaker and microphone PCMs and enables the matching RT713/RT1318 controls for
`ro.product.device=pvhk4`. Its discovery helper must allow the longer card ID
path. The mixer XML in this mixin lists the actual controls for legacy routing;
the running AIDL service configures those switches directly. PVHK4 uses blocking
ALSA I/O paced by the hardware, bypassing emulator-specific timing and the
intermediate nonblocking pipes that periodically inserted silent capture blocks.

Raw tinyplay playback of a quiet 50Hz sine on PCM 2 completed without errors.
Raw stereo PCM 4 capture was all zeros with `rt713-dmic FU1E Capture Switch`
disabled. Enabling all four values produced a varying signal (5.03s, peak 780,
RMS 39.42 on a signed 16-bit scale). This does not replace an acoustic check.
Before the HAL fix, an Android AudioRecord initialized but blocked on reading.
Framework verification of the new HAL passed after adb was reconnected:
AudioTrack completed all 240000 frames of a quiet 50Hz test and AudioRecord
returned all 480000 stereo samples for a five-second capture. The speaker PCM
was observed in RUNNING state. Playback and capture were repeated after a
short screen-off/on cycle. No acoustic listening test or full reboot
activation test was performed. The fixed APEX is installed in the persistent
vendor debug overlay and the same HAL binary is active through a temporary bind.

The module packaging recipe must copy both `modules.*` metadata and `.ko`
modules as regular files in the versioned module directory. Android libmodprobe
opens both with O_NOFOLLOW; symlinking them to the flat module directory
prevents the Dell loader from loading the sound drivers on a fresh boot.
The flat regular-file copies remain available for existing insmod users.
