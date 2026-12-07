# NextOS Framework Overlay

This directory contains the first framework resource overlay for the NextOS
signature blue theme.

- Primary seed: `#0755E9`
- Secondary seed: `#3985FF`
- Tertiary seed: `#A9C9FF`
- Theme style: `TONAL_SPOT`

The overlay follows the AOSP framework resource-overlay layout. It must be
added to the active GSI product's `PRODUCT_PACKAGE_OVERLAYS` (or equivalent
overlay mechanism) before it affects a built image. That product integration
has not yet been completed or build-tested. Do not treat these files alone as
proof that the running UI is blue.

Android's wallpaper-derived dynamic colors may still be applied by the
platform at runtime. The seed establishes the NextOS default palette source;
it does not disable dynamic color.
