<div align="center">
  <img src="assets/banner.svg" alt="Disabling -1 screen on Xiaomi Pad" width="100%" />
  <h1>Disabling -1 screen on Xiaomi Pad</h1>
  <p><strong>Disable Xiaomi App Vault / the minus-one screen on Xiaomi Pad, REDMI Pad and POCO Pad tablets.</strong></p>
  <p>
    <img src="https://img.shields.io/badge/version-1.1.0-6C8CFF?style=for-the-badge" alt="Version 1.1.0" />
    <img src="https://img.shields.io/badge/platform-KernelSU-7C5CFC?style=for-the-badge" alt="KernelSU" />
    <img src="https://img.shields.io/badge/device-Xiaomi_Pad-13A884?style=for-the-badge" alt="Xiaomi Pad" />
  </p>
  <p><a href="README_RU.md">Русская версия</a> · <a href="docs/COMPATIBILITY.md">Compatibility</a> · <a href="CHANGELOG.md">Changelog</a></p>
</div>

---

## Install

1. Download the ZIP from [Releases](https://github.com/Vanich-Chat-GPT/disabling--1-screen-on-tablets/releases).
2. Open KernelSU Manager and install it as a module.
3. The installer displays the tablet model, codename, firmware build, Android version, chipset and kernel version.
4. Reboot. During system startup, the module checks for supported components and disables the detected minus-one-screen package.

## Supported devices

The project targets Xiaomi Pad, REDMI Pad and POCO Pad tablets. The ROM must contain one of these package IDs:

- \`com.miui.personalassistant\`
- \`com.mi.globalminusscreen\`
- \`com.mi.android.globalminusscreen\`
- \`com.miui.minusscreen\`

If none is present, this module cannot change the minus-one screen on that ROM build.

## Package handling

The module disables the matching component through Android Package Manager; it does not uninstall the APK. On removal, it re-enables only packages that it disabled itself. State and logs are stored in the module directory.

## Device profile

The installer reads the tablet model, codename, manufacturer, HyperOS/MIUI version, full ROM build, Android/API level, security patch, SoC and kernel version. The snapshot is saved to \`config/device-info.prop\`; the boot log is \`config/minus_screen.log\`.

## Compatibility reports

The maintainer reports that the previous version worked on the Xiaomi-family tablets tested at a retail electronics shop. Exact model and ROM-build inventory was not recorded, so each new model should be verified separately. See [COMPATIBILITY.md](docs/COMPATIBILITY.md).

## Build

Requirements: POSIX shell and \`zip\`.

\`\`\`sh
sh scripts/build.sh
sh tests/smoke.sh
sh tests/installer_smoke.sh
\`\`\`

The ZIP is written to \`dist/\`.
