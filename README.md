English | [한국어](README.ko.md)

# NextOS 1.0 — Android 16 GSI

NextOS 1.0 is a custom Android 16 QPR2 Generic System Image for arm64 A/B
Treble devices, based on the LineageOS 23.2 and TrebleDroid build tree.

This repository preserves the upstream build system and patch set while
developing NextOS-specific branding, product configuration, and device
compatibility work. NextOS is an independent project; it is not an official
LineageOS release.

## NextOS product direction

- Android 16, arm64 A/B GSI.
- Planned GApps build using MindTheGapps.
- Signature blue palette: primary `#0755E9`, accent `#3985FF`, soft blue `#A9C9FF`.
- Original NextOS interface and branding.
- All system sounds must be original creations; do not copy or extract sounds
  from MIUI, Xiaomi, Samsung, Pixel, or other operating systems.
- Initial device target: Samsung Galaxy A33 5G (SM-A336E). Device compatibility
  is not yet verified.

See [NEXTOS.md](NEXTOS.md) for product requirements and release gates.
The NextOS framework overlay is connected through a patch to
`device/phh/treble/base.mk`; see [nextos/overlay](nextos/overlay/README.md).

## Build source and variants

The inherited build variant `arm64_bgN4` means arm64, MindTheGapps, ext4,
userdebug. The underlying Android build product remains named
`lineage_arm64_bgN4` internally because it is supplied by the upstream
LineageOS/TrebleDroid build tree. NextOS release artifacts are named
`nextos-1.0-<date>-UNOFFICIAL-arm64_<variant>.img.xz`.

| Variant | Meaning |
|---|---|
| `bgN4` | arm64, GApps (MindTheGapps), ext4, userdebug |
| `bvN4` | arm64, vanilla, ext4, userdebug |
| `bgNE` | arm64, GApps (MindTheGapps), erofs, userdebug |
| `bvNE` | arm64, vanilla, erofs, userdebug |

## Download

Get NextOS builds from this repository's [Releases](https://github.com/tangboi937-cpu/NextOS/releases).
A release should only be published after the image passes the inspection and
device-testing gates documented in NEXTOS.md.

## Install / test

The upstream GSI supports fastbootd and DSU workflows. **Do not assume the
generic install instructions are safe for every device.** Confirm the exact
device, partition layout, bootloader state, and vendor compatibility first.
For initial Galaxy A33 testing, prefer a reversible DSU test where supported;
do not overwrite the working system as the first test.

Builds inherited from this source are signed with test keys. Use at your own
risk. GSI behavior depends on the device's Treble vendor implementation.

## Build

The build tree is based on the LineageOS 23.2 manifest and the local manifest
in `manifest/lineage_gsi.xml`.

```bash
mkdir los23.2 && cd los23.2
repo init -u https://github.com/LineageOS/android.git -b lineage-23.2 --git-lfs
mkdir -p .repo/local_manifests
curl -o .repo/local_manifests/lineage_gsi.xml \
    https://raw.githubusercontent.com/tangboi937-cpu/NextOS/nextos-1.0/manifest/lineage_gsi.xml
repo sync -c --force-sync --optimized-fetch --no-tags --no-clone-bundle --prune -j8

lineage_gsi/scripts/build.sh
```

The script applies the inherited patches, builds the Treble app and selected
GSI variant, and writes compressed images, checksums, and a pinned manifest
snapshot under `release/<date>/`. It accepts `--sync`, `--reset`, and the
variants listed above. The default variant is `bgN4`.

The source project documents testing on Lenovo Legion Y700 2022 and Samsung
Galaxy A04 (SM-A045F). Those reports do **not** establish compatibility with
the Samsung Galaxy A33 5G (SM-A336E).

## Credits and upstream

NextOS builds on work from the LineageOS Team, TrebleDroid, the maintainers
of the inherited `lineage_gsi` patch set, MindTheGapps, and the contributors
listed in the upstream project history. Their licenses, notices, and
attributions must be preserved.

- [LineageOS](https://github.com/LineageOS)
- [TrebleDroid](https://github.com/TrebleDroid)
- [MindTheGapps](https://gitlab.com/MindTheGapps)
- [Inherited GSI project](https://github.com/kkhunter2/lineage_gsi)
