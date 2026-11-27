# Recovery and troubleshooting

If the home screen behaves unexpectedly:

1. Disable or remove the module in KernelSU Manager.
2. Reboot the tablet.
3. Inspect `config/minus_screen.log` before reinstalling.

The uninstall script accepts only the four package names listed in the module. It restores only packages recorded by the module during its own run.

For a bug report, include the tablet model, complete ROM build, Android version, KernelSU version and module log. Remove personal information from logs before posting.
