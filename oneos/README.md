# NextOS Android 16 guest package for OneOS

This folder documents the packaging contract for a future NextOS guest in the
main OneOS app.

## Target

- Guest: NextOS
- Android: 16
- SDK: 36
- Architecture: ARM64
- Payload: gzip-compressed ext4 system image (`.img.gz`)

## Package a finished image

The repository includes `scripts/package-nextos-oneos.sh`.

It accepts a finished `system.img`, verifies that its build properties report
SDK 36 and ARM64, then creates:

- `NextOS_Android16_ARM64.img.gz`
- `NextOS_Android16_ARM64.oneos.json`
- `SHA256SUMS`

The JSON records the actual compressed and raw byte counts and SHA-256 hashes.
The script deliberately refuses to invent these values.

## Important: current status

**No finished NextOS image is currently present in this repository.** The
pinned Ponces Treble AOSP Android 16 GSI is only a base image. The existing
NextOS framework overlay is source code and has not been compiled into that
prebuilt image. Therefore this repository does not yet contain a genuine
NextOS guest payload.

The package script is a packaging step, not an Android build system. It does
not add the image to OneOS or make it bootable there.

## Required OneOS integration (not yet done)

The main OneOS repository must explicitly add a new image entry and matching
guest integration. At minimum this requires:

1. An `ImageRef` for NextOS with SDK 36 and the measured image metadata.
2. A compatible image family and package/overlay set for the guest.
3. Any required framework, init, property, permission and runtime adaptations.
4. A device profile that explicitly allows the image.
5. Successful OneOS setup, switch, return and data-isolation tests on a
   supported device.

The upstream OneOS repository has not been modified by this project. Until
those steps and device tests are complete, NextOS must be described as
**package-preparation in progress**, not as a supported or selectable OneOS
system.

## Safety

OneOS is experimental and can affect phone data. Do not attempt a guest switch
with an untested image or on a device that cannot be recovered. Back up
important data and follow the current OneOS project guidance.
