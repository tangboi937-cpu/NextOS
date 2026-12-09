# NextOS customization

This directory contains the first source-level customization layer for NextOS.

## Signature color

NextOS uses a blue system accent. The initial framework resource overlay is:

`overlay/NextOSFrameworkOverlay/`

It defines the Android framework's accent-1 tonal palette in blue. The overlay
is packaged as `NextOSFrameworkOverlay` and targets the `android` framework
resource package.

## Include in an Android source build

The installer stages the package under `vendor/nextos/`. Include the staged
makefile from the NextOS product makefile:

```make
$(call inherit-product, vendor/nextos/nextos.mk)
```

The installer copies the overlay sources to
`vendor/nextos/overlay/NextOSFrameworkOverlay/` and the product makefile to
`vendor/nextos/nextos.mk`.

Ensure the overlay directory is visible to the build system's product
configuration and that the target Android branch exposes the referenced
framework overlay resources as overlayable. Overlay resource names and
overlayability can differ between Android branches, so verify the build output
before treating this as a completed system image.

## Validation status

The repository contents and install paths have been reviewed, but this overlay
has not yet been compiled against the selected Android 16 source tree or
boot-tested on a device. A successful XML/static check alone does not prove
that the target framework accepts every resource or that the overlay activates
at runtime.

## Current scope

- Blue framework accent palette: initial implementation.
- App icons, Settings redesign, boot animation and original system sounds:
  planned follow-on customization work.
- The downloaded Treble AOSP `system.img` is a prebuilt image. Adding these
  source files to GitHub does not modify that binary automatically. They take
  effect only when included in a compatible source build and rebuilt.
