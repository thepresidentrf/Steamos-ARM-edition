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

Phase 1 design baseline is complete. Phase 2 now has an ARM64 rootfs builder, artifact validator, provenance/checksum generation and GitHub Actions workflow on `dev`; the first automated build is being tested. A read-only CM1406 inventory collector and board-support audit are also present. No bootable SteamOS ARM image exists yet, and no rootfs artifact is considered validated until the workflow succeeds.

The existing Tarkin Arch project is retained as a hardware reference for the CM1406 boot path and peripheral support. Its installer is not part of our build process. Kernel, DTB, firmware and Depthcharge-compatible boot assets must be audited and pinned separately before image assembly.

Native ARM64 Steam, Gamescope, Vulkan gaming, x86 translation and Proton remain compatibility investigations. They are not promised by the base-system design.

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
