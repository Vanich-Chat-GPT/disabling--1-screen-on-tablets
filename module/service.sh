#!/system/bin/sh
# Xiaomi Pad minus-screen service.

MODDIR="\${0%/*}"
CONFIG_DIR="$MODDIR/config"
STATE_FILE="$CONFIG_DIR/disabled_by_module.txt"
LOG_FILE="$CONFIG_DIR/minus_screen.log"
DEVICE_INFO="$CONFIG_DIR/device-info.prop"

umask 077
mkdir -p "$CONFIG_DIR" || exit 0
: > "$LOG_FILE"
[ -f "$STATE_FILE" ] || : > "$STATE_FILE"

log() {
    printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null)" "$1" >> "$LOG_FILE"
}

if [ -r "$DEVICE_INFO" ]; then
    device_name=$(sed -n 's/^device_name=//p' "$DEVICE_INFO" | head -n 1)
    device_code=$(sed -n 's/^device_codename=//p' "$DEVICE_INFO" | head -n 1)
    rom_build=$(sed -n 's/^rom_build=//p' "$DEVICE_INFO" | head -n 1)
    log "Device: \${device_name:-unknown} (\${device_code:-unknown})"
    log "Firmware: \${rom_build:-unknown}"
fi

is_disabled_for_user_0() {
    pm list packages -d --user 0 2>/dev/null | grep -Fqx "package:$1"
}

is_installed() {
    pm path "$1" 2>/dev/null | grep -q '^package:'
}

tries=0
while [ "$tries" -lt 60 ]; do
    if pm list packages >/dev/null 2>&1; then
        break
    fi
    sleep 2
    tries=$((tries + 1))
done

if [ "$tries" -ge 60 ]; then
    log 'Package Manager did not become ready; no changes made.'
    exit 0
fi

for pkg in \
    com.miui.personalassistant \
    com.mi.globalminusscreen \
    com.mi.android.globalminusscreen \
    com.miui.minusscreen
do
    if ! is_installed "$pkg"; then
        log "Not installed: $pkg"
        continue
    fi

    if is_disabled_for_user_0 "$pkg"; then
        log "Already disabled (left unchanged): $pkg"
        continue
    fi

    if pm disable-user --user 0 "$pkg" >/dev/null 2>&1; then
        if ! grep -Fqx "$pkg" "$STATE_FILE" 2>/dev/null; then
            printf '%s\n' "$pkg" >> "$STATE_FILE"
        fi
        log "Disabled: $pkg"
    else
        log "Disable command failed: $pkg"
    fi
done

log 'Service finished.'
exit 0
