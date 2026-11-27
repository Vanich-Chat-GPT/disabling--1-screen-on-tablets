#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
MODULE_DIR="$ROOT_DIR/module"
DIST_DIR="$ROOT_DIR/dist"

command -v zip >/dev/null 2>&1 || {
    echo "Error: zip is required to build the module." >&2
    exit 1
}

for file in module.prop customize.sh service.sh uninstall.sh; do
    [ -f "$MODULE_DIR/$file" ] || {
        echo "Error: required module file is missing: $file" >&2
        exit 1
    }
done

VERSION=$(sed -n 's/^version=//p' "$MODULE_DIR/module.prop" | head -n 1)
[ -n "$VERSION" ] || {
    echo "Error: module version is missing from module/module.prop." >&2
    exit 1
}

chmod 0755 "$MODULE_DIR/customize.sh" "$MODULE_DIR/service.sh" "$MODULE_DIR/uninstall.sh"
mkdir -p "$DIST_DIR"
OUTPUT="$DIST_DIR/Disabling_-1_screen_on_Xiaomi_Pad-v\${VERSION}.zip"
rm -f "$OUTPUT"

(
    cd "$MODULE_DIR"
    zip -9 -q -r "$OUTPUT" .
)

unzip -t "$OUTPUT" >/dev/null
echo "Built: $OUTPUT"
