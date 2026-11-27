#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
TEST_DIR=$(mktemp -d)
trap 'rm -rf "$TEST_DIR"' EXIT HUP INT TERM

mkdir -p "$TEST_DIR/bin" "$TEST_DIR/module/config"
cp "$ROOT_DIR/module/service.sh" "$ROOT_DIR/module/uninstall.sh" "$TEST_DIR/module/"

cat > "$TEST_DIR/bin/pm" <<'MOCK_PM'
#!/bin/sh
STATE_FILE=${TEST_STATE:?}
case "$1" in
    list)
        if [ "${2:-}" = packages ] && [ "${3:-}" = -d ]; then
            while IFS= read -r package; do
                [ -n "$package" ] && printf 'package:%s\n' "$package"
            done < "$STATE_FILE"
        else
            printf 'package:com.miui.personalassistant\n'
        fi
        exit 0
        ;;
    path)
        case "${2:-}" in
            com.miui.personalassistant|com.mi.globalminusscreen|com.miui.minusscreen)
                printf 'package:/data/app/%s/base.apk\n' "$2"
                exit 0
                ;;
            *) exit 1 ;;
        esac
        ;;
    disable-user)
        package=${4:-}
        grep -Fqx "$package" "$STATE_FILE" || printf '%s\n' "$package" >> "$STATE_FILE"
        exit 0
        ;;
    enable)
        package=${4:-}
        grep -Fvx "$package" "$STATE_FILE" > "$STATE_FILE.tmp" || true
        mv "$STATE_FILE.tmp" "$STATE_FILE"
        exit 0
        ;;
esac
exit 1
MOCK_PM
chmod 0755 "$TEST_DIR/bin/pm"

# This package represents a state that existed before the module was installed.
printf '%s\n' com.miui.minusscreen > "$TEST_DIR/pre_disabled.txt"
export PATH="$TEST_DIR/bin:$PATH"
export TEST_STATE="$TEST_DIR/pre_disabled.txt"

sh "$TEST_DIR/module/service.sh"

for package in com.miui.personalassistant com.mi.globalminusscreen; do
    if ! grep -Fqx "$package" "$TEST_DIR/module/config/disabled_by_module.txt"; then
        echo "FAIL: newly disabled package was not recorded: $package" >&2
        exit 1
    fi
done

if grep -Fqx com.miui.minusscreen "$TEST_DIR/module/config/disabled_by_module.txt"; then
    echo 'FAIL: a package disabled before installation was recorded.' >&2
    exit 1
fi

sh "$TEST_DIR/module/uninstall.sh"

grep -Fqx com.miui.minusscreen "$TEST_DIR/pre_disabled.txt" || {
    echo 'FAIL: pre-disabled package was unexpectedly enabled.' >&2
    exit 1
}

for package in com.miui.personalassistant com.mi.globalminusscreen; do
    if grep -Fqx "$package" "$TEST_DIR/pre_disabled.txt"; then
        echo "FAIL: module-owned package was not restored: $package" >&2
        exit 1
    fi
done

echo 'PASS: fixed allowlist and uninstall restoration smoke test.'
