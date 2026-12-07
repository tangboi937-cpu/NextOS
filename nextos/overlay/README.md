# NextOS Framework Overlay

This directory is included by the generic Treble product through the
NextOS patch to `device/phh/treble/base.mk`.

The framework overlay sets Android 16's `theming_defaults` to use the
NextOS signature blue (`#0755E9`) as the source color for the TONAL_SPOT
dynamic palette. Android generates the tonal color ramps from this seed.
We intentionally do not hard-code individual `system_accent*_*` values,
which could conflict with runtime Monet palette generation.

The source tree must apply the patch under
`patches/personal/device_phh_treble/` before building. The effect still
needs confirmation in a compiled image and on a running device.
