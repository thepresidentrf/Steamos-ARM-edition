# SteamOS ARM Edition

An independent, SteamOS-inspired ARM64 gaming system targeting the ASUS Chromebook CM1406.

> This is a community project, not an official Valve SteamOS release.

## Goal

Build a bootable ARM64 system on external USB storage, reusing the device support that already works on the CM1406. ChromeOS on the internal storage is to remain untouched.

## Current direction

- **Base:** Arch Linux ARM64
- **Target:** ASUS CM1406 / `google,tarkin`
- **Desktop Mode:** a full desktop session for normal use and maintenance
- **Gaming Mode:** a separate controller-friendly session, subject to Steam and graphics compatibility
- **Boot target:** USB storage

## Status

<em>Early architecture and feasibility stage — no SteamOS ARM image is ready yet.</em>

The existing Tarkin Arch project reports working USB boot, display, keyboard, touchpad, MT7925 Wi-Fi, Mali-G57 desktop rendering, speakers and Bluetooth audio. We will verify what can be reused and independently retest it before calling it part of this project.

Steam ARM64, Gamescope, Vulkan gaming, x86 translation and Proton compatibility are open investigations. None is assumed to work merely because the desktop GPU path works.

## Repository map

- `docs/ARCHITECTURE.md` — system design and technical constraints
- `docs/ROADMAP.md` — development phases and release gates
- `hardware/cm1406/` — target-device support and hardware test record
- `gaming/` — Gaming Mode feasibility and integration

## Reference project

The initial hardware baseline comes from [boot-arch-linux-on-CM1406-asus-without-using-ssh](https://github.com/codebutnotnerd/boot-arch-linux-on-CM1406-asus-without-using-ssh). Its scripts and assets will only be adapted after checking their license, provenance and ChromeOS-specific behavior.

## Development

Active development takes place on the `dev` branch. The `main` branch is reserved for stable milestones.

See the [roadmap](docs/ROADMAP.md) before treating any feature as implemented.
