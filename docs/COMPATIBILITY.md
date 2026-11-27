# Xiaomi Pad compatibility / Совместимость планшетов Xiaomi Pad

## Supported device scope

This is a **package-based** module intended for Xiaomi Pad, REDMI Pad and POCO Pad tablets. Phones are outside the target scope because supported phone models can disable the minus screen through their settings. The module acts only if the ROM contains one of the exact App Vault / minus-screen package IDs in the allowlist. A device family name alone cannot guarantee that a particular regional ROM contains one of those packages.

## Maintainer-reported field testing

The maintainer reports that the earlier version of this module worked on the Xiaomi-family tablets tested in a retail electronics shop, with Jailbreak Mode (KernelSU-based environment) installed. The exact inventory of models, model numbers, ROM regions and full build strings was not recorded, so this is a **maintainer-reported broad test**, not a per-model certification list. The cleaned v1.0.2 build should still be rechecked on physical tablets.

| Device category | Compatibility statement |
|---|---|
| Xiaomi tablets | Maintainer reports successful operation on all tablets tested at the shop; exact models/builds not recorded |
| REDMI tablets | Included in the maintainer's reported tablet testing where present in the shop; exact models/builds not recorded |
| POCO tablets | Included only if among the devices actually tested; exact inventory not recorded |
| Phones | Outside this project’s target scope |

## Known maintainer device configuration

| Device | ROM / environment | Status |
|---|---|---|
| REDMI Pad SE 8.7 Wi-Fi (FLARE; model 24075RP89G) | Global HyperOS, Android 16; KernelSU / Jailbreak Mode | Earlier package reported working by maintainer; cleaned v1.0.2 build requires direct retest |

The maintainer's previously supplied build string was `OS3.0.303.0.WHXMIXM`. Do not infer that a newer firmware has been tested unless its exact build is recorded after a fresh test.

## Why model-specific results can differ

The script checks only these exact package IDs:

- `com.miui.personalassistant`
- `com.mi.globalminusscreen`
- `com.mi.android.globalminusscreen`
- `com.miui.minusscreen`

If none exists, the module makes no package changes. If Xiaomi changes the package name or integrates the minus screen into another component, this release will not disable that implementation. HyperOS version, region and preinstalled app variants may change behavior.

## How to record a new test

For reproducible per-model reporting, record:

1. Exact device name and model number.
2. Device codename, if known.
3. Full HyperOS build string and region suffix.
4. Android version.
5. Jailbreak Mode / KernelSU and manager version.
6. Whether the `-1` screen disappeared and which package appears in the module log.
7. Whether removing the module restored the package.

Do not mark a model as individually tested unless those details are available.
