#!/usr/bin/env bash
#
# Install the NextOS framework overlay sources into an Android source tree.
# This stages source files only; the product makefile must inherit nextos.mk.
#
set -euo pipefail

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 /path/to/android/source" >&2
    exit 2
fi

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
ANDROID_ROOT="$(cd "$1" && pwd)"

if [ ! -f "$ANDROID_ROOT/build/make/core/envsetup.mk" ]; then
    echo "The supplied path does not look like an Android source tree: $ANDROID_ROOT" >&2
    exit 1
fi

DEST="$ANDROID_ROOT/vendor/nextos"
mkdir -p "$DEST"
cp -R "$REPO_ROOT/customization/overlay" "$DEST/"
cp "$REPO_ROOT/product/nextos/nextos.mk" "$DEST/nextos.mk"

echo "NextOS overlay sources staged at: $DEST"
echo
echo "Next step: add this line to your NextOS product makefile:"
echo '$(call inherit-product, vendor/nextos/nextos.mk)'
echo
echo "Then build and inspect the overlay package. This script does not build or flash an image."
