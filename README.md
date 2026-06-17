# Vithar OS Build

Build infrastructure for **Vithar OS** — a personalised Android 14 (LineageOS 21) image for the OnePlus Nord (codename `avicii`), with Vithar as the integrated launcher, system identity, and bridge to the Hermes daemon on the Mac.

## What this does

This repository contains the build configuration that produces a signed, flashable Android image with:

- **Tier 1:** Custom boot animation with the Vithar mark, custom shutdown chime, "Vithar OS" system identity
- **Tier 2:** Vithar pre-installed as a system app, default launcher, default apps removed
- **Tier 3:** Vithar pre-granted all permissions (SMS, calls, location, notifications, etc.) without user prompts
- **Tier 4:** System service framework for the Vithar bridge daemon
- **Tier 5:** Lock screen overlay, incoming call UI hooks, notification routing configuration

## How to build

The build runs automatically on every push to `main` via GitHub Actions, or can be triggered manually from the Actions tab.

The resulting image is uploaded as a build artifact `vithar-os-avicii`.

## How to flash

Once built, the artifact is a `.zip` file that can be sideloaded to the OnePlus Nord via TWRP or the LineageOS recovery:

```bash
adb reboot bootloader
fastboot flash recovery recovery.img
fastboot reboot recovery
adb sideload vithar-os-avicii.zip
```

## Repository structure

```
.
├── .github/workflows/build.yml    # CI build configuration
├── vithar-build/                   # Tier 1-5 modifications
│   ├── vithar_tier1.mk            # Boot animation, branding
│   ├── vithar_tier2.mk            # Pre-installation
│   ├── vithar_tier3.mk            # Permission integration
│   ├── vithar_tier4.mk            # System service
│   ├── vithar_tier5.mk            # Deep OS mods
│   ├── bridge/                    # Init scripts
│   └── permissions/               # Default permissions XML
└── scripts/                        # Helper scripts
```

## Target device

- **Hardware:** OnePlus Nord (2020), codename `avicii`, model AC2003
- **Chipset:** Qualcomm Snapdragon 765G
- **Base OS:** LineageOS 21.0 (Android 14)
- **Bootloader:** Must be unlocked before flashing

## License

Personal project. Not for redistribution.
