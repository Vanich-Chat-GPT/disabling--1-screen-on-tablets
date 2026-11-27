# Changelog

## 1.0.2 — 2026-11-27

- Renamed the project to **Disabling -1 screen on Xiaomi Pad**.
- Restricted the documented target scope to Xiaomi Pad, REDMI Pad and POCO Pad tablets; phones are out of scope.
- Updated repository links and release archive naming.
- Kept the module ID unchanged for in-place upgrades.
- No changes to the package allowlist or system-modification behavior.

## 1.0.1 — 2026-11-27

- Expanded project scope and documentation from tablets to supported Xiaomi / REDMI / POCO phones and tablets.
- Added maintainer-reported field-test note: the earlier module reportedly worked on all Xiaomi-family tablets tested at a retail electronics shop using Jailbreak Mode; exact device/build inventory was not recorded.
- Clarified that phone compatibility is package-based and is not a per-model certification.
- Kept the same module ID to support an in-place update from the earlier project build.
- No kernel, CPU, GPU, scheduler, VM, I/O, `sysfs`, `procfs`, `setprop`, launcher, or SystemUI tweaks.

## 1.0.0 — 2026-11-27

- First focused release.
- Retained only the Xiaomi App Vault / minus-screen package allowlist.
- Added state tracking and guarded uninstall restoration.
