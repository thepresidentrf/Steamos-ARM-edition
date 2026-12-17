# Phase 1 — Technical specification

**Product:** SteamOS ARM Edition  
**Status:** Design baseline frozen; ready for implementation work  
**Target:** ASUS Chromebook CM1406 (google,tarkin)  
**Architecture:** AArch64 / ARM64  
**First boot medium:** USB storage only

## 1. Product definition

SteamOS ARM Edition is an independent ARM64 gaming operating system with two first-class sessions:

- **Gaming Mode:** controller-first, full-screen console interface.
- **Desktop Mode:** KDE Plasma desktop for maintenance, browsing and general computing.

It is not an official Valve release. The product identity, boot flow, session management, configuration and release process belong to this project. A Linux userspace is the technical foundation, not the user-facing product definition.

No claim is made that the native Steam client, Gamescope, Proton, x86 games or hardware-accelerated Vulkan gaming already work on this device. These are explicit engineering gates.

## 2. Frozen platform decisions

| Area | Decision |
|---|---|
| CPU architecture | AArch64 (ARM64), native userspace |
| Initial target | ASUS CM1406 / google,tarkin |
| SoC / GPU | MediaTek MT8189 / Mali-G57 (verify against device inventory before release) |
| Base userspace | Debian stable ARM64, minimal root filesystem |
| Desktop | KDE Plasma, added after base boot validation |
| Gaming shell | Dedicated controller-first session, not a nested desktop |
| Boot path | Reuse and audit the known CM1406 Depthcharge-compatible USB boot path |
| Kernel / DTB | Device-specific, pinned and versioned separately from userspace |
| Build host | GitHub Actions Linux runner; cross-architecture build steps must be explicit |
| Output of initial CI | Validation reports only; no fake bootable image |
| Storage policy | External USB only; internal ChromeOS storage is out of scope |

### Why Debian ARM64 as the initial userspace

The previous manual Arch installer path has been unreliable for this workflow. A Debian ARM64 root filesystem can be assembled reproducibly by CI without asking the user to run that installer. This is a base-system choice only; it does not change the SteamOS ARM Edition product goal.

The CM1406 boot chain, kernel, DTB, modules and firmware remain board-specific and must be audited independently. A generic Debian root filesystem is not a bootable Chromebook image.

## 3. System boundaries

Keep these components independently versioned:

1. **Board support:** kernel, DTB, modules, firmware, boot payload and USB partition layout.
2. **ARM64 base:** Debian root filesystem, package manifest, users, system services and update configuration.
3. **Hardware enablement:** display, Mali graphics, Wi-Fi, Bluetooth, audio, input, storage and power management.
4. **Desktop Mode:** KDE Plasma session and desktop utilities.
5. **Gaming Mode:** session manager, controller UI and Steam integration.
6. **Release tooling:** image assembly, checksums, manifest, recovery and installation documentation.

This separation allows the userspace to evolve without casually replacing a known-working board boot path.

## 4. Boot and storage design

- The first supported installation target is a removable USB drive.
- ChromeOS internal storage must remain untouched.
- The boot payload must be compatible with the CM1406's ChromeOS/Depthcharge boot route.
- The exact kernel, DTB, firmware and boot-payload source revisions must be recorded in a machine-readable manifest.
- Do not invent a generic UEFI assumption for this Chromebook.
- No build workflow may write to a physical disk.
- A future local USB writer must identify the target by model and capacity, reject internal storage, and require an explicit confirmation.
- Keep a recovery route that returns to ChromeOS by removing the USB drive, subject to the device's verified firmware configuration.

## 5. Initial base package policy

The base root filesystem stays small and ARM64-native. The initial package manifest is in build/config/packages-base.txt.

Do not include proprietary Steam components, Gamescope, Proton, x86 translation layers or unverified GPU blobs in the base image. Add them only after checking ARM64 availability, licensing, dependencies and real-device behavior.

## 6. Repository layout contract

- .github/workflows/ — safe CI validation and later build workflows.
- build/config/ — target metadata and package manifests.
- build/scripts/ — reproducible, non-destructive build and validation helpers.
- docs/ — architecture, decisions, hardware notes and release procedures.
- hardware/cm1406/ — board-specific inventory and test records.
- gaming/ — Gaming Mode and Steam compatibility work.

## 7. CI and reproducibility contract

Every build must record:
- source commit and build timestamp;
- target architecture and board;
- base distribution and release;
- package manifest hash;
- kernel, DTB, firmware and boot-payload revisions when integrated;
- artifact checksums and a clear bootability status.

Phase 1 CI validates repository metadata and shell scripts only. It must not publish an artifact labelled bootable.

## 8. Acceptance criteria for Phase 1

- [x] Product scope and non-official status documented.
- [x] ARM64 and CM1406 target fixed.
- [x] Base userspace decision documented.
- [x] Board boot path separated from generic userspace.
- [x] Desktop Mode and Gaming Mode boundaries defined.
- [x] USB-only and internal-storage safety rules defined.
- [x] Initial package manifest created.
- [x] Repository structure documented.
- [x] CI validation workflow created.
- [x] Validation script created and run successfully in GitHub Actions (all job steps passed).
- [ ] Physical CM1406 boot and peripheral validation — deliberately moved to the hardware integration phase; it cannot be honestly completed by repository-only work.

Phase 1 is complete when the repository validation workflow passes. Physical hardware validation is a separate acceptance gate before any bootable image is released.
