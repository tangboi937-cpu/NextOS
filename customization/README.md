# NextOS customization

This directory contains the first source-level customization layer for NextOS.

## Signature color

NextOS uses a blue system accent. The initial framework resource overlay is:

`overlay/NextOSFrameworkOverlay/`

It defines the Android framework's accent-1 tonal palette in blue. The overlay
is packaged as `NextOSFrameworkOverlay` and targets the `android` framework
resource package.

## Include in an Android source build

Include `product/nextos/nextos.mk` from the NextOS product makefile, for example:

```make
$(call inherit-product, product/nextos/nextos.mk)
```

Ensure the overlay directory is visible to the build system's product
configuration and that the target Android branch exposes the referenced
framework overlay resources as overlayable. Overlay resource names and
overlayability can differ between Android branches, so verify the build output
before treating this as a completed system image.

## Current scope

- Blue framework accent palette: initial implementation.
- App icons, Settings redesign, boot animation and original system sounds:
  planned follow-on customization work.
- The downloaded Treble AOSP `system.img` is a prebuilt image. Adding these
  source files to GitHub does not modify that binary automatically. They take
  effect only when included in a compatible source build and rebuilt.
