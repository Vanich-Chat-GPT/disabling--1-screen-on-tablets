#!/system/bin/sh
# Re-enable only packages this module itself disabled.

MODDIR="${0%/*}"
STATE_FILE="$MODDIR/config/disabled_by_module.txt"
LOG_FILE="$MODDIR/config/minus_screen.log"

log() {
    printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S' 2>/dev/null)" "$1" >> "$LOG_FILE"
}

[ -f "$STATE_FILE" ] || exit 0

while IFS= read -r pkg; do
    [ -n "$pkg" ] || continue

    case "$pkg" in
        com.miui.personalassistant|com.mi.globalminusscreen|com.mi.android.globalminusscreen|com.miui.minusscreen)
            if pm enable --user 0 "$pkg" >/dev/null 2>&1; then
                log "Restored: $pkg"
            else
                log "Could not restore (may be absent): $pkg"
            fi
            ;;
        *)
            # Ignore unexpected state-file contents; never run arbitrary pm commands.
            log "Ignored unknown package entry: $pkg"
            ;;
    esac
done < "$STATE_FILE"

exit 0
