#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
TEST_DIR=$(mktemp -d)
trap 'rm -rf "$TEST_DIR"' EXIT HUP INT TERM

mkdir -p "$TEST_DIR/bin" "$TEST_DIR/module/config"
cp "$ROOT_DIR/module/customize.sh" "$TEST_DIR/module/"
cp "$ROOT_DIR/module/module.prop" "$TEST_DIR/module/"
cp "$ROOT_DIR/module/service.sh" "$TEST_DIR/module/"
cp "$ROOT_DIR/module/uninstall.sh" "$TEST_DIR/module/"

cat > "$TEST_DIR/bin/getprop" <<'MOCK_GETPROP'
#!/bin/sh
case "$1" in
    ro.product.marketname) printf 'Redmi Pad SE 8.7\n' ;;
    ro.product.model) printf '24075RP89G\n' ;;
    ro.product.device) printf 'flare\n' ;;
    ro.product.manufacturer) printf 'Xiaomi\n' ;;
    ro.mi.os.version.name) printf '3.0\n' ;;
    ro.build.display.id) printf 'OS3.0.303.0.WHXMIXM\n' ;;
    ro.build.version.release) printf '16\n' ;;
    ro.build.version.sdk) printf '36\n' ;;
    ro.build.version.security_patch) printf '2026-09-01\n' ;;
    ro.soc.model) printf 'MT6768\n' ;;
    *) printf '\n' ;;
esac
MOCK_GETPROP

cat > "$TEST_DIR/bin/pm" <<'MOCK_PM'
#!/bin/sh
case "$1" in
    list) printf 'package:com.miui.personalassistant\n' ; exit 0 ;;
    path)
        [ "\${2:-}" = com.miui.personalassistant ] || exit 1
        printf 'package:/data/app/com.miui.personalassistant/base.apk\n'
        exit 0
        ;;
esac
exit 1
MOCK_PM

chmod 0755 "$TEST_DIR/bin/getprop" "$TEST_DIR/bin/pm"
export PATH="$TEST_DIR/bin:$PATH"
export MODPATH="$TEST_DIR/module"
export CUSTOMIZE="$TEST_DIR/module/customize.sh"

cat > "$TEST_DIR/run-installer.sh" <<'RUN_INSTALLER'
#!/bin/sh
ui_print() { printf '%s\n' "$1"; }
set_perm() {
    target=$1; owner=$2; group=$3; mode=$4
    [ "$owner:$group:$mode" = '0:0:0755' ] || exit 91
    chmod 0755 "$target"
}
. "$CUSTOMIZE"
RUN_INSTALLER
sh "$TEST_DIR/run-installer.sh" > "$TEST_DIR/output.txt"

grep -Fq 'Redmi Pad SE 8.7' "$TEST_DIR/output.txt"
grep -Fq 'OS3.0.303.0.WHXMIXM' "$TEST_DIR/output.txt"
grep -Fq 'Найдено совместимых компонентов: 1' "$TEST_DIR/output.txt"
grep -Fq 'INSTALLATION COMPLETE' "$TEST_DIR/output.txt"
grep -Fq 'KernelSU' "$TEST_DIR/output.txt"
grep -Fqx 'device_codename=flare' "$TEST_DIR/module/config/device-info.prop"
grep -Fqx 'android_version=16' "$TEST_DIR/module/config/device-info.prop"

[ -x "$TEST_DIR/module/service.sh" ]
[ -x "$TEST_DIR/module/uninstall.sh" ]

echo 'PASS: installer UI, device profile, package scan, and permissions.'
