# NovaOS for Anbernic RG34XXSP

NovaOS is a custom, iiSU-inspired interface project for the Anbernic RG34XXSP.

## Important status

This first source package contains the **NovaOS frontend theme layer and installer**, not a complete standalone firmware image. It is not yet safe to describe it as a tested flashable OS: bootloader, kernel/device-tree, panel revision, suspend/resume, audio, controls, and the newer 1GB hardware revision all need physical-device validation.

The safest development path is to preserve the stock card and test on a separate microSD card.

## Hardware target

- Device: Anbernic RG34XXSP
- SoC: Allwinner H700 (64-bit Cortex-A53)
- Display: 720 x 480, landscape
- Controls: Nintendo-labelled face buttons
- Lid: Hall sensor / clamshell sleep behavior
- RAM: 1gb; 2gb model could possibly work but its best to check the
  memory and see if its 1gb since 1gb is the best option

## Base firmware

KNULLI is the intended initial compatibility base because it has an RG34XX-SP image. However, the 1GB hardware revision has had separate compatibility issues from older 2GB units. Do not flash an old image blindly. Confirm the exact hardware revision and use a KNULLI build explicitly confirmed for that revision.

Useful references:
- KNULLI releases: https://github.com/knulli-cfw/distribution/releases
- RG34XXSP KNULLI issue tracking: https://github.com/knulli-cfw/distribution/issues/481
- RG34XXSP hardware: https://anbernic.com/products/rg34xxsp

## What is included

- `themes/nova-iiSU/`: first-pass EmulationStation/Batocera-style theme
- `scripts/install-theme.sh`: installs the theme into `/userdata/themes`
- `.github/workflows/package.yml`: validates XML and creates a downloadable theme bundle
- No ROMs, BIOS files, proprietary firmware, or emulator binaries are included

## Install the theme on a compatible KNULLI installation

1. Boot KNULLI from a separate test microSD card.
2. Enable its supported network/SSH access method.
3. Copy this project folder to the handheld.
4. Run:

   ```sh
   chmod +x scripts/install-theme.sh
   sudo ./scripts/install-theme.sh
   ```

5. Select **Nova iiSU** in the EmulationStation theme settings and restart the frontend.

If your KNULLI build uses a different userdata mount or theme directory, inspect its configuration before running the installer.

## Build artifact

Push this repository to GitHub. The `Package NovaOS theme` workflow validates `theme.xml` and publishes a ZIP artifact. This workflow packages the frontend layer; it does **not** manufacture a bootable firmware image.

## Next firmware milestone

Before producing a flashable image, identify whether the handheld is the original 2GB revision or the later 1GB revision. Then select a matching, tested kernel/device-tree image and validate boot, screen, audio, controls, Wi-Fi, lid sleep, and resume on the actual handheld.
