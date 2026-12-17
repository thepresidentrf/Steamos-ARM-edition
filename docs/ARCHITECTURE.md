# Architecture — SteamOS ARM Edition

## Project status

Phase 1 defines the architecture for an independent ARM64 gaming operating system targeting the ASUS Chromebook CM1406. It is not an official Valve SteamOS release and is not yet a bootable product.

## Target hardware

- Device: ASUS Chromebook CM1406
- ChromeOS board identifier: google,tarkin
- SoC / GPU: MediaTek MT8189 / Mali-G57 (reported by the reference project; physical verification remains required)
- Target architecture: AArch64 (ARM64)
- Initial boot target: external USB storage; preserve ChromeOS on internal storage

## System layers

1. **Boot and board support** — CM1406-specific kernel, DTB, modules, firmware, Depthcharge-compatible boot payload and USB partition layout. These are separate from the generic userspace.
2. **Base operating system** — minimal Debian stable ARM64 userspace, package manifest and system services. This is a technical foundation, not the product identity.
3. **Hardware enablement** — Mali-G57 graphics path, Wi-Fi, Bluetooth, audio, keyboard, touchpad, display, storage and power management.
4. **Desktop Mode** — KDE Plasma for general use, configuration, updates and recovery.
5. **Gaming Mode** — a separate controller-first session with Steam integration where supported ARM64 software and graphics drivers permit it.
6. **System UX** — branded boot, session selection, settings, update workflow and recovery tools.

## Session model

Desktop Mode and Gaming Mode are separate login/session targets sharing one installed system. Gaming Mode must not start a nested desktop compositor. Switching sessions must stop the active session cleanly and provide a safe fallback to Desktop Mode.

## Graphics and compatibility risks

The reference Tarkin project documents a Mali-G57 GPU path for selected Wayland applications, with limitations in X11, Chromium/Electron acceleration, Qt Quick and video decoding. These observations are upstream reports, not validation of this project.

They do not establish that Steam, Gamescope, Vulkan gaming, Proton or any particular game will work. Each component needs an ARM64 availability check and a real-device test. Keep software-rendering and terminal recovery paths available.

## Reuse policy

The reference Tarkin project is a board-support reference, not an installer to run blindly. Before adapting any script or binary:
- inspect its license and attribution requirements;
- identify ChromeOS-host-specific assumptions;
- isolate Tarkin-specific support from distribution-level features;
- preserve upstream notices and record the source revision;
- avoid importing installer code that changes firmware flags or partitions unless explicitly required and separately reviewed.

## Safety and data preservation

- Development and test images target USB storage.
- Never target internal eMMC/UFS storage in an installer.
- Do not change firmware flags automatically as part of routine updates.
- Any future destructive USB writer must identify the target, show its model and capacity, reject internal storage and require explicit confirmation.
- Keep a recoverable known-good USB image before testing boot changes.

## Current decisions

- Product: SteamOS ARM Edition, not a generic desktop rebrand.
- Architecture: native AArch64.
- Initial userspace: minimal Debian stable ARM64.
- Desktop: KDE Plasma.
- Gaming: separate controller-first session, subject to compatibility tests.
- Device boot support: separately audited CM1406 kernel, DTB, firmware and Depthcharge path.
