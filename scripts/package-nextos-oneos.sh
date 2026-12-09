#!/usr/bin/env bash
#
# Package a finished NextOS Android 16 ARM64 system.img for OneOS-style
# image delivery. This creates the gzip payload and factual metadata only;
# it does not build or patch the Android image, or register it in OneOS.
#
# Usage:
#   bash scripts/package-nextos-oneos.sh [system.img] [output-directory]
#
set -euo pipefail

ROOT="$(cd "$(dirname "\${BASH_SOURCE[0]}")/.." && pwd)"
IMAGE="\${1:-$ROOT/base/treble-aosp-android16/system.img}"
OUT_DIR="\${2:-$ROOT/dist/oneos-nextos-android16}"
GZ_NAME="NextOS_Android16_ARM64.img.gz"

for tool in gzip sha256sum stat debugfs python3; do
    command -v "$tool" >/dev/null 2>&1 || {
        echo "Missing required tool: $tool" >&2
        exit 2
    }
done

[[ -f "$IMAGE" ]] || { echo "Image not found: $IMAGE" >&2; exit 2; }
mkdir -p "$OUT_DIR"

PROPS="$(mktemp)"
trap 'rm -f "$PROPS"' EXIT
if ! debugfs -R 'cat /build.prop' "$IMAGE" >"$PROPS" 2>/dev/null; then
    if ! debugfs -R 'cat /system/build.prop' "$IMAGE" >"$PROPS" 2>/dev/null; then
        echo "Could not read build.prop from the ext4 image." >&2
        exit 1
    fi
fi

get_prop() {
    sed -n "s/^$1=//p" "$PROPS" | head -n 1
}

SDK="$(get_prop ro.build.version.sdk)"
BUILD_ID="$(get_prop ro.build.id)"
FINGERPRINT="$(get_prop ro.build.fingerprint)"
ABI_LIST="$(get_prop ro.product.cpu.abilist)"
ABI="$(get_prop ro.product.cpu.abi)"

[[ "$SDK" == "36" ]] || {
    echo "Expected Android 16 / SDK 36; image reports SDK '\${SDK:-missing}'." >&2
    exit 1
}
[[ "$ABI_LIST" == *"arm64-v8a"* || "$ABI" == "arm64-v8a" ]] || {
    echo "Expected ARM64 image; build properties report ABI '\${ABI_LIST:-\${ABI:-missing}}'." >&2
    exit 1
}
[[ -n "$BUILD_ID" && -n "$FINGERPRINT" ]] || {
    echo "Build ID or fingerprint is missing; refusing to emit incomplete metadata." >&2
    exit 1
}

GZ_PATH="$OUT_DIR/$GZ_NAME"
META_PATH="$OUT_DIR/NextOS_Android16_ARM64.oneos.json"
SUM_PATH="$OUT_DIR/SHA256SUMS"

echo "Compressing $IMAGE ..."
gzip -n -9 -c "$IMAGE" > "$GZ_PATH"

RAW_BYTES="$(stat -c %s "$IMAGE")"
RAW_SHA="$(sha256sum "$IMAGE" | awk '{print $1}')"
GZ_BYTES="$(stat -c %s "$GZ_PATH")"
GZ_SHA="$(sha256sum "$GZ_PATH" | awk '{print $1}')"

export GZ_NAME SDK BUILD_ID FINGERPRINT RAW_BYTES RAW_SHA GZ_BYTES GZ_SHA
python3 - "$META_PATH" <<'PY'
import json
import os
import sys

data = {
    "id": "nextos-android16-arm64",
    "name": "NextOS",
    "variant": "Android 16 ARM64 guest",
    "sdk": int(os.environ["SDK"]),
    "buildId": os.environ["BUILD_ID"],
    "fingerprint": os.environ["FINGERPRINT"],
    "file": os.environ["GZ_NAME"],
    "compressedBytes": int(os.environ["GZ_BYTES"]),
    "compressedSha256": os.environ["GZ_SHA"],
    "rawBytes": int(os.environ["RAW_BYTES"]),
    "rawSha256": os.environ["RAW_SHA"],
    "status": "package-prepared; OneOS integration and device testing pending",
}
with open(sys.argv[1], "w", encoding="utf-8") as f:
    json.dump(data, f, indent=2)
    f.write("\n")
PY

(
    cd "$OUT_DIR"
    sha256sum "$GZ_NAME" "$(basename "$META_PATH")" > "$SUM_PATH"
)

echo "Package files created:"
echo "  $GZ_PATH"
echo "  $META_PATH"
echo "  $SUM_PATH"
echo
echo "SDK:             $SDK"
echo "Build ID:        $BUILD_ID"
echo "Compressed size: $GZ_BYTES bytes"
echo "Compressed SHA:  $GZ_SHA"
echo "Raw size:        $RAW_BYTES bytes"
echo "Raw SHA:         $RAW_SHA"
echo
echo "This is not yet a selectable OneOS guest. OneOS still needs a matching"
echo "ImageRef, image-family/package-set integration, device profile and tests."
