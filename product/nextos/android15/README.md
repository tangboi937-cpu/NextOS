# NextOS Android 15 GSI port

## Target

- Android: 15 (AOSP Android 15 GSI source branch)
- Architecture: ARM64
- Initial build type: AOSP-only (no bundled Google Mobile Services)
- Product identity: NextOS
- Signature accent: blue
- Intended consumer: VMOS+ local GSI import

## Important status

This directory is a porting plan, not a built ROM. The repository currently
contains an Android 16-oriented customization overlay and base-image tooling.
Those files have not been proven compatible with Android 15.

No Android 15 `system.img` has been built, customized, imported into VMOS+,
or boot-tested. Do not rename an unrelated GSI and present it as NextOS.

## Build approach

Use the Android Open Source Project's Android 15 GSI source branch and its
ARM64 GSI build target, following the current official AOSP GSI build
documentation. Build the unmodified AOSP GSI first, then port and validate
NextOS changes against that exact Android 15 framework.

The initial build should omit GMS. Google Play services are proprietary and
must not be assumed to be part of an independently built AOSP image. Any
Google apps/services integration must use a separately authorized distribution
method.

## Porting checklist

- [ ] Set up a supported Linux AOSP build environment with adequate storage,
      memory, CPU, and network capacity.
- [ ] Sync the Android 15 GSI source branch.
- [ ] Build the ARM64 GSI and preserve its build manifest and checksums.
- [ ] Port the NextOS blue framework overlay; verify every resource name and
      overlayability on Android 15 before enabling it.
- [ ] Add NextOS product identity and original branding assets.
- [ ] Add only original NextOS system sounds.
- [ ] Rebuild and run static image checks.
- [ ] Confirm VMOS+ accepts the resulting raw GSI image and document the
      required import format.
- [ ] Test boot and basic guest functionality before calling the package
      usable.

## Packaging

Only after a real Android 15 ARM64 `system.img` has been built and validated
should it be packaged for VMOS+. The final archive name is planned as
`NextOS_Android15_VMOSPlus.zip`. The exact ZIP layout must follow VMOS+'s
GSI-import requirements; do not assume that placing an arbitrary image in a
ZIP is sufficient.

## References

- Android GSI overview: https://developer.android.com/topic/generic-system-image
- Android GSI releases: https://developer.android.com/topic/generic-system-image/releases
- AOSP GSI documentation: https://source.android.com/docs/core/tests/vts/gsi
