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

Initial framework overlay sources are in [nextos/overlay](nextos/overlay/README.md). They define the NextOS blue palette and an Android 16 Material You theme seed:

- Primary: `#0755E9`
- Secondary: `#3985FF`
- Tertiary: `#A9C9FF`

**Integration is pending:** the overlay has not yet been added to the active GSI product's `PRODUCT_PACKAGE_OVERLAYS` or equivalent build configuration. It will not affect a compiled image until that wiring is completed and verified.

## Build baseline

The inherited build tree documents the `bgN4` variant as arm64 + MindTheGapps + ext4 + userdebug. Keep this as the initial GApps build target while NextOS changes are developed.

## Compatibility and release gates

Before calling any build a NextOS beta or flashable release:

1. Confirm the exact device model, bootloader state, partition layout, and Treble/VNDK compatibility.
2. Check the vendor image and required device-specific overlays, permissions, init configuration, and sepolicy.
3. Integrate the NextOS overlay into the product and verify the resulting resource overlay in the built image.
4. Build successfully and inspect the resulting system image and checksums.
5. Prefer a reversible DSU test where supported; do not overwrite the user's working system as the first test.
6. Test boot, setup, Wi-Fi (including captive-portal sign-in), mobile network, Bluetooth, audio, cameras, sensors, charging, and power management.
7. Record known issues and tested device/build fingerprints in release notes.

## Current status

The repository has NextOS project documentation, NextOS-named release artifacts, and initial blue framework overlay source files. The overlay is not yet wired into the product build. No NextOS image has been compiled or boot-tested, and Galaxy A33 support remains unverified.
