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

## Blue theme implementation

The NextOS framework overlay lives in [nextos/overlay](nextos/overlay/README.md). The build patch at [0001-nextos-blue-framework-overlay.patch](patches/personal/device_phh_treble/0001-nextos-blue-framework-overlay.patch) adds that overlay directory to `PRODUCT_PACKAGE_OVERLAYS` in the Treble base product.

The overlay sets Android 16's `theming_defaults` to use `#0755E9` as the source color for the `TONAL_SPOT` dynamic palette. Android generates the tonal color ramps from this seed; the overlay does not hard-code runtime-generated palette entries.

The patch is applied by the existing `scripts/build.sh` patch workflow. **The patch has not yet been run against a synced Android source tree or verified by a successful build**, so the compiled result still needs validation.

## Build baseline

The inherited build tree documents the `bgN4` variant as arm64 + MindTheGapps + ext4 + userdebug. Keep this as the initial GApps build target while NextOS changes are developed.

## Compatibility and release gates

Before calling any build a NextOS beta or flashable release:

1. Confirm the exact device model, bootloader state, partition layout, and Treble/VNDK compatibility.
2. Check the vendor image and required device-specific overlays, permissions, init configuration, and sepolicy.
3. Run the patch workflow and confirm the NextOS overlay is included in the product build.
4. Build successfully and inspect the resulting system image and checksums.
5. Prefer a reversible DSU test where supported; do not overwrite the user's working system as the first test.
6. Test boot, setup, Wi-Fi (including captive-portal sign-in), mobile network, Bluetooth, audio, cameras, sensors, charging, and power management.
7. Record known issues and tested device/build fingerprints in release notes.

## Current status

The repository has NextOS project documentation, NextOS-named release artifacts, a blue framework resource overlay, and a patch that wires the overlay into the Treble base product. The patch has not yet been applied in a full Android source checkout, and no NextOS image has been compiled or boot-tested. Galaxy A33 support remains unverified.
