# SteamOS ARM Edition

An independent ARM64 gaming operating system targeting the ASUS Chromebook CM1406.

> This is an independent community project, not an official Valve SteamOS release.

## Product goal

Deliver a console-style ARM64 operating system with two integrated experiences:

- **Gaming Mode:** controller-first, full-screen gaming interface.
- **Desktop Mode:** KDE Plasma desktop for normal computer use and system maintenance.

The product is SteamOS ARM Edition. Debian stable ARM64 is the initial userspace foundation only; it is not the product identity or the final user experience.

## Frozen Phase 1 platform

- **Architecture:** native AArch64 / ARM64.
- **Device:** ASUS Chromebook CM1406, board identifier google,tarkin.
- **SoC / GPU:** MediaTek MT8189 / Mali-G57 (to be revalidated on the physical device).
- **Base userspace:** minimal Debian stable ARM64.
- **Desktop:** KDE Plasma.
- **Gaming interface:** separate controller-first session, dependent on native ARM64 software compatibility.
- **Boot medium:** external USB storage.
- **Internal storage:** ChromeOS must remain untouched.

## Current status

Phase 1 design baseline is complete. Phase 2's first full ARM64 rootfs build has **passed GitHub Actions**: the ARM64 userspace was built, archive integrity and required files were validated, checksums passed, and the non-bootable artifact was uploaded. The run is [Build #8](https://github.com/thepresidentrf/Steamos-ARM-edition/actions/runs/50003926033). The artifact is named `steamos-arm64-bookworm-rootfs-099d7a956786c9c0808ecc9fe89821fa6d921259` and is retained until 2026-12-31.

This is a root filesystem, not a bootable image. The read-only CM1406 inventory collector and upstream board-support audit are present. Exact kernel, DTB, modules, firmware and Depthcharge-compatible boot assets still need to be matched to the actual Chromebook before a USB image can be assembled.

The existing Tarkin Arch project is retained only as a hardware reference; its installer is not part of our build process. No build step writes to the Chromebook's internal storage.

Native ARM64 Steam, Gamescope, Vulkan gaming, x86 translation and Proton remain compatibility investigations. They are not promised by the base-system build.

## Repository map

- docs/PHASE-1-TECHNICAL-SPEC.md — frozen system decisions and acceptance criteria
- docs/ARCHITECTURE.md — system layers and technical constraints
- docs/BASE-IMAGE-STRATEGY.md — userspace and board-support strategy
- docs/ROADMAP.md — phases and release gates
- build/config/ — CM1406 metadata and base package manifest
- build/scripts/ — safe validation and build helpers
- hardware/cm1406/ — board-specific support and hardware test record
- gaming/ — Gaming Mode and Steam compatibility work

## Safety

All initial development targets USB storage. No CI workflow writes to a physical disk. No installer may target internal ChromeOS storage. A generic ARM64 root filesystem must never be labelled a bootable CM1406 image.

## Development

Active development takes place on dev. The main branch is reserved for stable milestones.
