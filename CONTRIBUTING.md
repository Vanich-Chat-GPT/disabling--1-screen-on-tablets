# Contributing

Please keep this project single-purpose.

- Do not add CPU/GPU tuning, kernel parameters, `sysfs` / `procfs` writes, `setprop` tweaks, launcher modifications, or unrelated package debloating.
- Any new package ID must be justified as the Xiaomi App Vault / minus-screen component, not merely as a Xiaomi system package.
- Preserve the uninstall rule: restore only packages this module successfully disabled.
- Add device reports only with the full firmware and root-environment details listed in `docs/COMPATIBILITY.md`.
- Run `sh -n module/service.sh module/uninstall.sh` and `./scripts/build.sh` before submitting changes.
