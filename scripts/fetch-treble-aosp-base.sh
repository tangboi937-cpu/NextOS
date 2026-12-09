#!/usr/bin/env bash
#
# Fetch the pinned Ponces TrebleDroid AOSP Android 16 ARM64 A/B GApps GSI.
# The compressed image is verified before it is extracted.
#
# Usage:
#   bash scripts/fetch-treble-aosp-base.sh [output-directory]
#
set -euo pipefail

readonly RELEASE_TAG="v2025.06.25"
readonly IMAGE_NAME="aosp-arm64-ab-gapps-16.0-20250625.img.xz"
readonly SHA256="dec9b30e5419548731bb3f796a1a62a0838b49801cf1060571fd7535d8ec0a40"
readonly DOWNLOAD_URL="https://github.com/ponces/treble_aosp/releases/download/${RELEASE_TAG}/${IMAGE_NAME}"

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="${1:-$ROOT/base/treble-aosp-android16}"
mkdir -p "$OUT_DIR"

for cmd in curl sha256sum xz; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Missing required command: $cmd" >&2
        echo "Install curl, coreutils, and xz-utils (Termux: pkg install curl coreutils xz-utils)." >&2
        exit 1
    fi
done

ARCHIVE="$OUT_DIR/$IMAGE_NAME"
IMAGE="$OUT_DIR/system.img"
TMP="$ARCHIVE.part"

cleanup() { rm -f "$TMP"; }
trap cleanup EXIT

echo "Downloading Ponces Treble AOSP $RELEASE_TAG (ARM64 A/B + GApps)..."
curl --fail --location --retry 3 --output "$TMP" "$DOWNLOAD_URL"

echo "$SHA256  $TMP" | sha256sum --check --status || {
    echo "SHA-256 verification failed; refusing to use the download." >&2
    exit 1
}
mv "$TMP" "$ARCHIVE"

echo "Testing compressed image..."
xz --test "$ARCHIVE"

echo "Extracting system.img..."
xz --decompress --stdout "$ARCHIVE" > "$IMAGE"

cat > "$OUT_DIR/BASE-INFO.txt" <<INFO
NextOS base image
Source: https://github.com/ponces/treble_aosp
Release: $RELEASE_TAG
Android: 16.0
Variant: ARM64 A/B with GApps
Archive SHA-256: $SHA256
Image: system.img
INFO

echo "Base image prepared:"
echo "  $IMAGE"
echo "Keep the original .img.xz archive and BASE-INFO.txt for provenance."
echo "This prepares the upstream base; it does not yet apply NextOS branding or patches."
