# Disabling -1 screen on Xiaomi Pad

A single-purpose KernelSU module for **Xiaomi Pad, REDMI Pad and POCO Pad tablets**. It disables the Xiaomi App Vault / minus-one-screen component when the tablet ROM contains one of the exact package IDs listed below.

[Русская версия](README_RU.md) · [Compatibility](docs/COMPATIBILITY.md) · [Changelog](CHANGELOG.md)

## Scope

The module checks only these package IDs for Android user 0:

- `com.miui.personalassistant`
- `com.mi.globalminusscreen`
- `com.mi.android.globalminusscreen`
- `com.miui.minusscreen`

It does not uninstall APKs. It records only packages it successfully disabled, and on uninstall it re-enables only those recorded packages.

It does **not** modify the kernel, CPU/GPU, scheduler, RAM/VM/I/O, system properties, launcher, SystemUI, animations, or recommendations in other Xiaomi apps.

## Compatibility

This project targets Xiaomi Pad, REDMI Pad and POCO Pad tablets. Compatibility is package-based: the ROM must include one of the exact package IDs above. Phones are outside the target scope because supported phone models can disable the minus screen through their settings.

The maintainer reports that an earlier version worked on the Xiaomi-family tablets tested at a friend's electronics shop with a KernelSU-based Jailbreak Mode environment. The exact model/build inventory was not recorded. This is not per-model certification. The cleaned v1.0.2 build still needs direct retesting on individual tablet ROMs.

## Install

Install the ZIP through KernelSU Manager and reboot the tablet. Use the ZIP attached to the corresponding GitHub Release when available. If the ROM uses a different package ID, this build leaves it unchanged.

## Build

Requirements: POSIX shell and `zip`.

Run:

```sh
./scripts/build.sh
./tests/smoke.sh
```

The module archive is written to `dist/`.

## Recovery

Remove the module through KernelSU Manager. The uninstall script restores only packages recorded by this module. Packages that were already disabled before installation are not re-enabled.

## Safety

The v1.0.2 scripts pass shell syntax checks and a smoke test with a mocked Package Manager. The cleaned build has not been independently retested on every tablet model or ROM. Review the compatibility notes before installing.

See [SECURITY.md](SECURITY.md), [NOTICE.md](NOTICE.md), and [CONTRIBUTING.md](CONTRIBUTING.md).
