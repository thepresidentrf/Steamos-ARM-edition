# Gaming Mode

Gaming Mode is a planned, separate session intended for controller-first use.

## Current prototype

- `bin/steam-arm-session` detects a Steam launcher or the native ARM64 client at `~/.local/share/Steam/steamrtarm64/steam` and requests Steam's gamepad UI.
- `scripts/cm1406-gaming-preflight.sh` collects a read-only hardware and software report.
- Neither script installs packages, changes boot configuration, writes to internal storage, or assumes Steam is available.

Run the diagnostic from the existing Arch USB installation:

```sh
bash gaming/scripts/cm1406-gaming-preflight.sh
```

Check whether the launcher can see Steam:

```sh
bash gaming/bin/steam-arm-session --check
```

See [Steam ARM64 integration notes](../docs/STEAM-ARM64.md) before attempting to install a client. The Armbian approach is a reference, not a CM1406 installer.

## Next implementation gates

1. Confirm the native ARM64 client bootstrap and Steam UI on the target system.
2. Confirm that the Mali-G57 graphics stack exposes the APIs required by the chosen UI.
3. Evaluate FEX and ARM64 Proton compatibility tools only after the native client works.
4. Evaluate Gamescope only after its ARM64 build and runtime requirements are verified.
5. Keep Desktop Mode and a terminal recovery session available.

## Compatibility boundaries

- SteamOS for x86-64 is not a drop-in ARM64 distribution.
- A native ARM64 Steam client does not make x86-64 or Windows games native.
- FEX and Proton are separate experimental compatibility layers.
- Vulkan support in a browser or desktop app does not prove Vulkan gaming support.
- Performance must be measured on the actual CM1406.
- Valve does not currently support Steam on ARM hardware as a general Linux platform.

No game compatibility claims should be published without a reproducible test on the target hardware.
