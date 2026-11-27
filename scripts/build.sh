#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
MODULE_DIR="$ROOT_DIR/module"
DIST_DIR="$ROOT_DIR/dist"

if ! command -v zip >/dev/null 2>&1; then
    echo "Error: zip is required to build the module." >&2
    exit 1
fi

VERSION=$(sed -n 's/^version=//p' "$MODULE_DIR/module.prop" | head -n 1)
if [ -z "$VERSION" ]; then
    echo "Error: module version is missing from module/module.prop." >&2
    exit 1
fi

mkdir -p "$DIST_DIR"
OUTPUT="$DIST_DIR/Disabling_-1_screen_on_Xiaomi_Pad-v${VERSION}.zip"
rm -f "$OUTPUT"

(
    cd "$MODULE_DIR"
    zip -9 -q -r "$OUTPUT" .
)

echo "Built: $OUTPUT"
