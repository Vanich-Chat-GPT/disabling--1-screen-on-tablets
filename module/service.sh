#!/system/bin/sh
# Disabling -1 screen on Xiaomi Pad
# Only disables the exact Xiaomi App Vault / minus-screen packages listed below.
# No system properties, kernel interfaces, CPU/GPU controls, or other package changes.

MODDIR="${0%/*}"
CONFIG_DIR="$MODDIR/config"
STATE_FILE="$CONFIG_DIR/disabled_by_module.txt"
LOG_FILE="$CONFIG_DIR/minus_screen.log"

umask 077
mkdir -p "$CONFIG_DIR" || exit 0
: > "$LOG_FILE"
[ -f "$STATE_FILE" ] || : > "$STATE_FILE"

log() {
    printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null)" "$1" >> "$LOG_FILE"
}

is_disabled_for_user_0() {
    pm list packages -d --user 0 2>/dev/null | grep -Fqx "package:$1"
}

is_installed() {
    pm path "$1" 2>/dev/null | grep -q '^package:'
}

# Wait for Package Manager; run in late_start service mode, not early boot.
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

# Deliberately narrow allowlist. Do not add unrelated Xiaomi system packages.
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
        # Record only packages this module successfully disabled, so uninstall
        # never enables a package that was already disabled before installation.
        if ! grep -Fqx "$pkg" "$STATE_FILE" 2>/dev/null; then
            printf '%s\n' "$pkg" >> "$STATE_FILE"
        fi
        log "Disabled: $pkg"
    else
        log "Disable command failed: $pkg"
    fi
done

exit 0
