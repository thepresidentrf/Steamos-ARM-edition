# Steam on ARM64 — integration notes

## What is available

Valve publishes a Linux ARM64 Steam client through a public-beta manifest. This is a real ARM64 client path, distinct from installing the conventional x86-64 Steam package.

Armbian documents an ARM64 integration that:
- installs the client under `~/.local/share/Steam`;
- launches `steamrtarm64/steam`;
- uses the FEX tool shipped with Steam and an Arch Linux ARM guest root filesystem for x86-64 Linux games;
- uses an ARM64 Proton compatibility tool for Windows games.

Reference: [Armbian Steam integration documentation](https://docs.armbian.com/software/steam/).

## What this means for CM1406

This gives SteamOS ARM Edition a credible client candidate, but it is not a ready-made CM1406 installer.

The CM1406 has a Mali-G57 GPU and a device-specific graphics stack. The Armbian procedure assumes its own host packages and graphics environment. We must not copy its install/purge commands blindly or assume its FEX graphics path works with Tarkin's Mali setup.

Valve's Steam for Linux issue tracker has stated that Steam on ARM hardware is not currently supported by Valve: [Valve issue tracker](https://github.com/ValveSoftware/steam-for-linux/issues/13451). Treat this client as experimental and keep a non-Steam desktop/recovery path.

## Integration strategy

1. Preserve the existing Tarkin USB boot chain, kernel, DTB, firmware and working desktop.
2. First confirm the target system's page size, graphics devices, Vulkan/EGL interfaces and available memory.
3. Prototype installation of the native ARM64 client into the user's home directory only; do not alter boot or system partitions.
4. Launch the native client directly from `~/.local/share/Steam/steamrtarm64/steam` in a separate session.
5. Test the Steam UI independently from game execution.
6. Only then evaluate FEX and ARM64 Proton compatibility tools, with the Mali-G57 graphics path treated as an explicit blocker until measured.

## Current project code

- `gaming/bin/steam-arm-session` detects either a `steam` wrapper or the native `steamrtarm64/steam` binary and requests Steam's gamepad UI.
- `gaming/scripts/cm1406-gaming-preflight.sh` checks for the native client and reports system graphics details without changing the machine.

These scripts do not install Steam, FEX or Proton. No game compatibility is claimed until tested on the CM1406.
