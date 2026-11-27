# Security and recovery

This module has a narrow package-management scope. It does not patch the kernel or write to kernel control interfaces.

If the launcher or home feed behaves unexpectedly:

1. Disable or remove the module in KernelSU Manager.
2. Reboot.
3. If needed, inspect the module log before reinstalling.

The uninstall script only accepts the four exact package names in the module allowlist. It does not execute package names from arbitrary input.

For a suspected bug, open a GitHub issue with the device model, complete ROM build, Android version, KernelSU version, and the module log. Remove personal information from logs before posting.
