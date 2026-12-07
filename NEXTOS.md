# NextOS 1.0

NextOS is a custom Android 16 GSI project based on the LineageOS 23.2 / TrebleDroid build tree in this repository.

## Product goals

- Android 16, arm64 A/B GSI.
- Google Apps and Google Play services included in the planned GApps build.
- Blue is the signature accent color: primary `#0755E9`, bright accent `#3985FF`, soft accent `#A9C9FF`.
- Original NextOS interface and branding; do not present this as stock LineageOS branding.
- All system sounds must be original creations. Do not copy or extract sounds from MIUI, Xiaomi, Samsung, Pixel, or other operating systems.

## Initial target device

- Samsung Galaxy A33 5G
- Model: SM-A336E
- Device compatibility is **not yet verified**. A successful generic Treble build does not prove that this device's vendor implementation, Wi-Fi, cameras, audio, biometrics, or boot flow will work.

## Build baseline

The inherited build tree documents the `bgN4` variant as arm64 + MindTheGapps + ext4 + userdebug. Keep this as the initial GApps build target while NextOS changes are developed.

## Compatibility and release gates

Before calling any build a NextOS beta or flashable release:

1. Confirm the exact device model, bootloader state, partition layout, and Treble/VNDK compatibility.
2. Check the vendor image and required device-specific overlays, permissions, init configuration, and sepolicy.
3. Build successfully and inspect the resulting system image and checksums.
4. Prefer a reversible DSU test where supported; do not overwrite the user's working system as the first test.
5. Test boot, setup, Wi-Fi (including captive-portal sign-in), mobile network, Bluetooth, audio, cameras, sensors, charging, and power management.
6. Record known issues and tested device/build fingerprints in release notes.

## Current status

This file records the NextOS product direction only. It does not claim that NextOS branding, UI, sounds, device support, or any bootable image have been implemented yet.
