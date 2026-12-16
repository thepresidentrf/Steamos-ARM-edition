# Architecture — SteamOS ARM Edition

## Project status

Early design and integration phase. This is an independent, SteamOS-inspired ARM64 gaming distribution for the ASUS Chromebook CM1406. It is **not an official Valve SteamOS release** and is not yet a bootable product.

## Target hardware

- Device: ASUS Chromebook CM1406
- ChromeOS board identifier: `google,tarkin`
- SoC/GPU reported by the existing device-specific Arch project: MediaTek MT8189 / Mali-G57
- Target architecture: AArch64 (ARM64)
- Initial boot target: external USB storage; preserve ChromeOS on internal storage

Hardware details must be revalidated against the running device and source project before building release images.

## System layers

1. **Boot and board support** — reuse the known-working CM1406 USB boot path, kernel/DTB integration, firmware requirements and device configuration from the existing Tarkin Arch project. Do not modify the internal ChromeOS installation as part of normal development.
2. **Base operating system** — Arch Linux ARM64 userspace, package management and system services.
3. **Hardware enablement** — Mali-G57 graphics path, Wi-Fi, Bluetooth, audio, keyboard, touchpad, display and power management. Track tested and untested features separately.
4. **Desktop session** — a maintainable Wayland desktop session for configuration, updates and general use.
5. **Gaming session** — a separate controller-friendly Steam-style session. Start with Steam Big Picture where the ARM64 client and graphics stack permit it; do not assume x86 games or Proton work.
6. **System UX** — branded boot artwork, session selector, settings and update workflow, added only after the underlying sessions are reliable.

## Session model

Desktop Mode and Gaming Mode are separate login/session targets sharing one installed system. Gaming Mode must not launch a nested desktop compositor. A session switch should stop the active session cleanly before starting the other.

## Graphics and compatibility risks

The reference Tarkin project documents a Mali-G57 GPU path using the ChromeOS Vulkan driver with Mesa Zink for selected Wayland applications. It also documents limitations: X11 applications may fail under its GPU launcher, Chromium/Electron may fall back to CPU rendering, Qt Quick applications may crash, and video decoding remains CPU-based.

This does **not** establish that Steam, Gamescope, Vulkan gaming, Proton or any particular game will work. Each component needs an ARM64 availability check and a real-device test. Keep software-rendering and terminal recovery paths available.

## Reuse policy

The reference project is an upstream dependency/reference, not a directory to copy wholesale. Before adapting any script or binary:
- inspect its license and attribution requirements;
- identify ChromeOS-host-specific assumptions;
- isolate Tarkin-specific support from distribution-level features;
- preserve upstream notices and record the source revision;
- avoid importing installer code that changes firmware flags or partitions unless explicitly required and separately reviewed.

## Safety and data preservation

- Development and test images target USB storage.
- Never target the internal eMMC/UFS device in an installer.
- Do not change firmware flags automatically as part of a routine update.
- Any destructive USB operation must identify the target, show its size/model and require explicit confirmation.
- Keep a recoverable, known-good USB image before testing boot changes.

## Current decision

Build a device-specific Arch ARM foundation first, then add a separate gaming session. Do not start by replacing the kernel, boot chain or GPU stack that already works.
