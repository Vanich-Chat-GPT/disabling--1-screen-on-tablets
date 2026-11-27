#!/system/bin/sh
# Xiaomi Pad minus-screen module installer UI.
# Runs in the KernelSU/Magisk module installation environment.

SKIPUNZIP=0

if ! command -v ui_print >/dev/null 2>&1; then
    ui_print() { printf '%s\n' "$1"; }
fi

installer_abort() {
    ui_print ""
    ui_print "  [ERROR] $1"
    if command -v abort >/dev/null 2>&1; then
        abort "$1"
    else
        exit 1
    fi
}

clean_value() {
    printf '%s' "$1" | tr '\r\n' '  ' | sed 's/[[:space:]][[:space:]]*/ /g; s/^ //; s/ $//'
}

get_prop() {
    raw=$(getprop "$1" 2>/dev/null)
    clean_value "$raw"
}

pick_prop() {
    for key in "$@"; do
        value=$(get_prop "$key")
        if [ -n "$value" ]; then
            printf '%s' "$value"
            return 0
        fi
    done
    return 0
}

if [ -z "\${MODPATH:-}" ]; then
    installer_abort "Не найден путь установки модуля (MODPATH)."
fi

if [ ! -f "$MODPATH/module.prop" ] || [ ! -f "$MODPATH/service.sh" ] || [ ! -f "$MODPATH/uninstall.sh" ]; then
    installer_abort "Архив модуля повреждён: отсутствуют обязательные файлы."
fi

umask 077
mkdir -p "$MODPATH/config" || installer_abort "Не удалось создать каталог конфигурации."

DEVICE_NAME=$(pick_prop ro.product.marketname ro.product.model ro.product.system.model ro.product.vendor.model)
DEVICE_MODEL=$(pick_prop ro.product.model ro.product.vendor.model ro.product.system.model)
DEVICE_CODE=$(pick_prop ro.product.device ro.product.vendor.device ro.build.product)
MANUFACTURER=$(pick_prop ro.product.manufacturer ro.product.brand)
HYPEROS=$(pick_prop ro.mi.os.version.name ro.miui.ui.version.name)
ROM_BUILD=$(pick_prop ro.build.display.id ro.build.version.incremental ro.build.id)
ANDROID_VERSION=$(pick_prop ro.build.version.release)
ANDROID_API=$(pick_prop ro.build.version.sdk)
SECURITY_PATCH=$(pick_prop ro.build.version.security_patch)
SOC=$(pick_prop ro.soc.model ro.hardware)
KERNEL_VERSION=$(uname -r 2>/dev/null)
KSU_VERSION=\${KSU_VER:-"Не определена"}
KSU_KERNEL_CODE=\${KSU_KERNEL_VER_CODE:-"?"}

[ -n "$DEVICE_NAME" ] || DEVICE_NAME="Не определено"
[ -n "$DEVICE_MODEL" ] || DEVICE_MODEL="Не определена"
[ -n "$DEVICE_CODE" ] || DEVICE_CODE="Не определён"
[ -n "$MANUFACTURER" ] || MANUFACTURER="Xiaomi / неизвестно"
[ -n "$HYPEROS" ] || HYPEROS="Не определена"
[ -n "$ROM_BUILD" ] || ROM_BUILD="Не определена"
[ -n "$ANDROID_VERSION" ] || ANDROID_VERSION="Не определена"
[ -n "$ANDROID_API" ] || ANDROID_API="?"
[ -n "$SECURITY_PATCH" ] || SECURITY_PATCH="Не указан"
[ -n "$SOC" ] || SOC="Не определён"
[ -n "$KERNEL_VERSION" ] || KERNEL_VERSION="Не определено"

{
    printf 'device_name=%s\n' "$DEVICE_NAME"
    printf 'device_model=%s\n' "$DEVICE_MODEL"
    printf 'device_codename=%s\n' "$DEVICE_CODE"
    printf 'manufacturer=%s\n' "$MANUFACTURER"
    printf 'hyperos=%s\n' "$HYPEROS"
    printf 'rom_build=%s\n' "$ROM_BUILD"
    printf 'android_version=%s\n' "$ANDROID_VERSION"
    printf 'android_api=%s\n' "$ANDROID_API"
    printf 'security_patch=%s\n' "$SECURITY_PATCH"
    printf 'soc=%s\n' "$SOC"
    printf 'kernel=%s\n' "$KERNEL_VERSION"
    printf 'kernelsu_version=%s\n' "$KSU_VERSION"
    printf 'kernelsu_kernel_code=%s\n' "$KSU_KERNEL_CODE"
} > "$MODPATH/config/device-info.prop"

PACKAGE_IDS='
com.miui.personalassistant
com.mi.globalminusscreen
com.mi.android.globalminusscreen
com.miui.minusscreen
'
FOUND_COUNT=0
FOUND_NAMES=''
PM_READY=0
if command -v pm >/dev/null 2>&1 && pm list packages >/dev/null 2>&1; then
    PM_READY=1
    for package in $PACKAGE_IDS; do
        if pm path "$package" 2>/dev/null | grep -q '^package:'; then
            FOUND_COUNT=$((FOUND_COUNT + 1))
            case "$package" in
                com.miui.personalassistant) label='Xiaomi App Vault / Personal Assistant' ;;
                com.mi.globalminusscreen) label='Global Minus Screen' ;;
                com.mi.android.globalminusscreen) label='Global Minus Screen (Android)' ;;
                com.miui.minusscreen) label='MIUI Minus Screen' ;;
                *) label="$package" ;;
            esac
            FOUND_NAMES="\${FOUND_NAMES}\n  ✓ $label"
        fi
    done
fi

ui_print ""
ui_print "  ╔════════════════════════════════════════════════════╗"
ui_print "  ║          X I A O M I   P A D   S E R I E S          ║"
ui_print "  ║              MINUS SCREEN CONTROL                  ║"
ui_print "  ╠════════════════════════════════════════════════════╣"
ui_print "  ║             DISABLING  -1  SCREEN  v1.1.0           ║"
ui_print "  ╚════════════════════════════════════════════════════╝"
ui_print ""
ui_print "  ◇  ПОДГОТОВКА УСТАНОВКИ"
ui_print "  [■□□□□] Подключение к системным данным..."
sleep 0.15
ui_print "  [■■□□□] Определение модели планшета..."
sleep 0.15
ui_print "  [■■■□□] Чтение версии прошивки и Android..."
sleep 0.15
ui_print "  [■■■■□] Поиск компонентов экрана -1..."
sleep 0.15
ui_print "  [■■■■■] Формирование профиля устройства..."
sleep 0.15
ui_print ""
ui_print "  ┌─ DEVICE PROFILE ────────────────────────────────────"
ui_print "  │ Устройство : $DEVICE_NAME"
ui_print "  │ Модель     : $DEVICE_MODEL"
ui_print "  │ Кодовое имя: $DEVICE_CODE"
ui_print "  │ Производит.: $MANUFACTURER"
ui_print "  ├─ FIRMWARE & SYSTEM ─────────────────────────────────"
ui_print "  │ HyperOS/MIUI: $HYPEROS"
ui_print "  │ Сборка ROM  : $ROM_BUILD"
ui_print "  │ Android     : $ANDROID_VERSION (API $ANDROID_API)"
ui_print "  │ Патч защиты : $SECURITY_PATCH"
ui_print "  │ Чипсет      : $SOC"
ui_print "  │ Ядро        : $KERNEL_VERSION"
ui_print "  │ KernelSU    : $KSU_VERSION (kernel code $KSU_KERNEL_CODE)"
ui_print "  └─────────────────────────────────────────────────────"
ui_print ""
ui_print "  ◇  АНАЛИЗ КОМПОНЕНТОВ"
if [ "$PM_READY" -eq 1 ]; then
    if [ "$FOUND_COUNT" -gt 0 ]; then
        ui_print "  Найдено совместимых компонентов: $FOUND_COUNT"
        printf '%b\n' "$FOUND_NAMES" | while IFS= read -r line; do
            [ -n "$line" ] && ui_print "  $line"
        done
    else
        ui_print "  Компоненты из списка не найдены."
        ui_print "  На этой прошивке модуль не изменит пакеты."
    fi
else
    ui_print "  Package Manager пока недоступен."
    ui_print "  Проверка компонентов повторится после загрузки."
fi
ui_print ""
ui_print "  ◇  ЗАВЕРШЕНИЕ"
ui_print "  [✓] Профиль устройства сохранён."
ui_print "  [✓] Модуль подготовлен к запуску."
ui_print "  [→] Перезагрузи планшет для применения изменений."
ui_print ""
ui_print "  ═══════════════  INSTALLATION COMPLETE  ═══════════════"
ui_print ""

if command -v set_perm >/dev/null 2>&1; then
    set_perm "$MODPATH/customize.sh" 0 0 0755
    set_perm "$MODPATH/service.sh" 0 0 0755
    set_perm "$MODPATH/uninstall.sh" 0 0 0755
else
    chmod 0755 "$MODPATH/customize.sh" "$MODPATH/service.sh" "$MODPATH/uninstall.sh" 2>/dev/null
fi
chmod 0600 "$MODPATH/config/device-info.prop" 2>/dev/null
