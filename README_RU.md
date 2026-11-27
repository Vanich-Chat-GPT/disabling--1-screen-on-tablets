<div align="center">
  <img src="assets/banner.svg" alt="Disabling -1 screen on Xiaomi Pad" width="100%" />
  <h1>Disabling -1 screen on Xiaomi Pad</h1>
  <p><strong>Отключение Xiaomi App Vault / экрана −1 на планшетах Xiaomi Pad, REDMI Pad и POCO Pad.</strong></p>
  <p>
    <img src="https://img.shields.io/badge/version-1.1.0-6C8CFF?style=for-the-badge" alt="Версия 1.1.0" />
    <img src="https://img.shields.io/badge/platform-KernelSU-7C5CFC?style=for-the-badge" alt="KernelSU" />
    <img src="https://img.shields.io/badge/device-Xiaomi_Pad-13A884?style=for-the-badge" alt="Xiaomi Pad" />
  </p>
  <p><a href="README.md">English</a> · <a href="docs/COMPATIBILITY.md">Совместимость</a> · <a href="CHANGELOG.md">История изменений</a></p>
</div>

---

## Установка

1. Скачай ZIP из раздела [Releases](https://github.com/Vanich-Chat-GPT/disabling--1-screen-on-tablets/releases).
2. Открой KernelSU Manager и установи архив как модуль.
3. Во время установки появится экран с моделью планшета, кодовым именем, прошивкой, Android, чипсетом и версией ядра.
4. Перезагрузи планшет. После запуска системы модуль проверит поддерживаемые компоненты и отключит найденный экран −1.

## Совместимые устройства

Проект предназначен для Xiaomi Pad, REDMI Pad и POCO Pad. Результат зависит от того, присутствует ли в прошивке один из поддерживаемых пакетов:

- \`com.miui.personalassistant\`
- \`com.mi.globalminusscreen\`
- \`com.mi.android.globalminusscreen\`
- \`com.miui.minusscreen\`

Если ни один пакет не найден, модуль не сможет изменить экран −1 на этой сборке ROM.

## Установка и восстановление

Модуль отключает найденный компонент через Android Package Manager. APK не удаляется. При удалении модуль включает только те пакеты, которые сам отключил после установки. Состояние и журнал сохраняются в каталоге модуля.

## Профиль устройства

Во время установки считываются модель, codename, производитель, версия HyperOS/MIUI, полная сборка ROM, Android/API, security patch, SoC и версия ядра. Снимок сохраняется в \`config/device-info.prop\`, журнал запуска — в \`config/minus_screen.log\`.

Для просмотра журнала:

\`\`\`sh
su -c 'cat /data/adb/modules/disabling_minus_screen_on_tablets/config/minus_screen.log'
\`\`\`

## Совместимость и отчёты

Сопровождающий сообщает, что предыдущая версия работала на планшетах, проверенных в магазине техники. Точный список моделей и сборок не записывался. Поэтому новые модели следует проверять отдельно. Подробности и формат отчёта — в [COMPATIBILITY.md](docs/COMPATIBILITY.md).

## Сборка

Требуются POSIX shell и \`zip\`:

\`\`\`sh
sh scripts/build.sh
sh tests/smoke.sh
sh tests/installer_smoke.sh
\`\`\`

ZIP появится в \`dist/\`.
