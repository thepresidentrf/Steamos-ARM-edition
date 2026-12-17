# Debian ARM64 port — proposed build path

## Decision

Evaluate Debian ARM64 as the userspace base for SteamOS ARM Edition instead of Arch Linux ARM. The target remains the ASUS Chromebook CM1406 (google,tarkin, MediaTek MT8189, AArch64) and the first installation target remains external USB storage.

This is a change of userspace distribution, not a replacement for the device boot chain.

## Important distinction

A Debian ARM64 root filesystem archive is not, by itself, a bootable Chromebook image. The CM1406 still needs a compatible kernel, device tree, firmware, ChromeOS/Depthcharge-compatible signed kernel payload, and a tested USB partition layout. These pieces must be obtained and validated independently.

The existing Tarkin project is currently the reference for board-specific boot support. We must inspect its license, exact files, build assumptions and compatibility before reusing anything. Do not copy its installer blindly and do not run its disk-writing steps as part of CI.

## Staged implementation

### Stage 1 — Debian rootfs artifact (hosted CI)

- Use Debian's official arm64 userspace packages.
- Build in a disposable GitHub Actions runner, not on the Chromebook.
- Produce a compressed rootfs archive and SHA-256 checksum as CI artifacts.
- Keep the initial package set minimal: systemd, dbus, network tools, sudo, OpenSSH server disabled by default, firmware utilities where redistributable, and diagnostic tools.
- Do not bundle Steam, Gamescope, Proton, or proprietary GPU components until ARM64 availability and licensing are verified.
- Mark the artifact as ROOTFS-ONLY / NOT BOOTABLE.

### Stage 2 — CM1406 board integration

- Identify a known-good CM1406 kernel, DTB, modules and firmware set.
- Record exact source URLs, commit IDs, licenses and hashes.
- Confirm the kernel configuration supports the required storage, display, input, Wi-Fi, Bluetooth and audio devices.
- Determine the correct Depthcharge/ChromeOS USB boot payload and signing process.
- Keep all image assembly offline from the internal eMMC; no CI job may write to a user's device.

### Stage 3 — USB image assembly

- Assemble a USB image only after Stage 2 is reproducible.
- Require explicit device selection and destructive-operation confirmation in any local writer.
- Never target /dev/mmcblk0 or any internal storage device.
- Publish image, SHA-256 checksum, build manifest, limitations and recovery instructions together.

### Stage 4 — SteamOS-style experience

- Add Desktop Mode first.
- Add a separate Gaming Mode only after a supported ARM64 Steam client and working graphics stack are demonstrated on the CM1406.
- Treat Gamescope, Vulkan gaming, x86 translation and Proton as unverified until tested on hardware.

## Current status

- [x] Debian ARM64 selected as the candidate userspace for evaluation.
- [ ] Build reproducible Debian ARM64 rootfs in GitHub Actions.
- [ ] Validate rootfs boot with CM1406 board support.
- [ ] Produce a tested USB image.
- [ ] Add Desktop Mode.
- [ ] Evaluate native ARM64 Steam and Gaming Mode.

## Safety and release rules

- ChromeOS internal storage must remain untouched.
- No workflow in this repository may flash or write to a physical device.
- No artifact may be described as a bootable image until it has been tested on the CM1406.
- A failed boot must have a documented path back to ChromeOS by removing the USB device; firmware boot flags and recovery behavior must be documented separately.