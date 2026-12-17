# Base image strategy — SteamOS ARM Edition

## Product versus foundation

The deliverable is **SteamOS ARM Edition**, an independent ARM64 gaming operating system. Debian is selected only as the initial ARM64 userspace foundation. This is not a plan to ship a generic Debian desktop with a Steam wallpaper or theme.

The project owns the system identity, boot integration, session handling, Gaming Mode, Desktop Mode, configuration, update policy and release engineering.

## Initial technical choice

- Base userspace: Debian stable ARM64.
- Target: ASUS CM1406 (google,tarkin).
- Board support: independently pinned CM1406 kernel, DTB, modules, firmware and Depthcharge-compatible boot payload.
- First output: a minimal root filesystem, then a separately assembled USB image after board integration.
- Desktop: KDE Plasma, introduced after the base system boots reliably.
- Gaming: dedicated controller-first session, conditional on native ARM64 Steam and graphics compatibility.

## Why this route

The earlier manual Arch installer workflow is not a dependable build process for this project. Building an ARM64 root filesystem in CI provides a reproducible and reviewable starting point without asking the user to run that installer on ChromeOS.

The choice of userspace does not determine the final product experience. It also does not solve the board boot chain: a generic ARM64 rootfs cannot boot this Chromebook by itself.

## Non-goals for the first rootfs

- No claim of official Valve SteamOS compatibility.
- No bundled x86 emulation or Proton promise.
- No assumption that Gamescope or Vulkan gaming works on Mali-G57.
- No proprietary or unlicensed components.
- No image writing to physical disks from CI.
- No modification of internal ChromeOS storage.

## Promotion gates

A rootfs may be promoted to a CM1406 USB image only when the exact kernel, DTB, modules, firmware, boot payload and partition layout are reproducible and reviewed. An image may be called bootable only after repeated physical-device tests and a documented recovery path.
