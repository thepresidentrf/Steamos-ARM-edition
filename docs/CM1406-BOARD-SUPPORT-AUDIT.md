# CM1406 board-support audit — Phase 2

**Target:** ASUS Chromebook CM1406 / `google,tarkin` / MediaTek MT8189 / Mali-G57  
**Reference snapshot:** upstream Tarkin installer v1.70, commit `d13f95e04ab41c7ae6d71dda7f78e375dffe33a8`  
**Reference license:** MIT (retain notices and attribution if code is reused)

## Findings from the pinned upstream documentation

The upstream project reports the following on a physical CM1406:

- USB boot in ChromeOS Developer Mode;
- built-in display, keyboard and touchpad;
- MT7925 Wi-Fi;
- Hyprland rendering on Mali-G57 using its device-specific GPU path;
- speakers and Bluetooth audio.

The same reference explicitly records limitations:

- hardware video decoding is unavailable;
- suspend is disabled;
- touchscreen and microphone input are unconfirmed;
- some first-boot and recovery paths are not fully hardware-tested;
- GPU acceleration is not a generic Mesa configuration and has application-specific limits.

These are upstream-reported results, not tests performed by SteamOS ARM Edition.

## Boot-chain finding

The upstream implementation uses the Chromebook's ChromeOS/Depthcharge-compatible kernel boot path. Its documented USB flow relies on Developer Mode and firmware settings that permit external developer-signed kernels. It uses ChromeOS tooling such as `cgpt` and `futility` to prepare/verify the kernel partition.

This is not a conventional UEFI PC boot. Do not build a generic GRUB/UEFI image and assume it will boot this device.

The reference installer can alter firmware flags and erase a selected USB drive. SteamOS ARM Edition does not invoke that installer automatically. Any reuse of its boot logic must be isolated, reviewed and protected by an explicit USB-only safety layer.

## What is and is not pinned

Pinned reference:
- repository: `codebutnotnerd/boot-arch-linux-on-CM1406-asus-without-using-ssh`
- release: `v1.70`
- commit: `d13f95e04ab41c7ae6d71dda7f78e375dffe33a8`
- license: MIT

Not yet pinned because they must be matched to the actual Chromebook firmware/kernel currently installed:
- exact ChromeOS kernel build and ABI;
- exact kernel image accepted by this device's Depthcharge configuration;
- matching `/lib/modules/<kernel-release>`;
- exact device-tree blob/overlay used by the running kernel;
- required firmware files and hashes;
- verified USB GPT layout and kernel partition attributes.

A repository commit alone does not pin these binary assets. They must be inventoried from the actual device and checked for licensing and compatibility before inclusion.

## Read-only inventory procedure

The repository includes:

`hardware/cm1406/collect-device-inventory.sh`

Run it from ChromeOS shell/VT2 without sudo:

```sh
bash hardware/cm1406/collect-device-inventory.sh
```

It writes `/var/tmp/steamos-arm-cm1406-inventory.txt`. It only reads system metadata and omits serial numbers, MAC addresses, disk UUIDs, HWIDs and Wi-Fi credentials. It does not mount, partition, write disks or change firmware flags.

The resulting report is required before kernel/DTB/module/firmware binaries can be safely pinned. Review the report before sharing it.

## Physical-device observations — 2026-12-17

The user-provided read-only diagnostics from the actual ChromeOS VT2 session confirm additional facts on this CM1406:

- running kernel: `6.6.147-09727-ga904fa39a73f` on AArch64;
- device tree compatible strings: `google,tarkin` and `mediatek,mt8189`;
- DRM device exposes `card0` and `renderD128`, with connectors `eDP-1`, `HDMI-A-1` and `DP-1`;
- platform device `13000000.gpu` is registered under `/sys/bus/platform/drivers/mali`;
- `/sys/class/misc/mali0` exists and `/sys/module/mali_kbase` is present, confirming the ARM Mali kbase kernel driver interface is registered;
- `/sys/class/devfreq/13000000.gpu` and Mali tracepoints are present;
- `/sys/bus/platform/drivers/mediatek-drm` is present and the DRM device resolves through the MediaTek display driver;
- the inspected `/lib/firmware/mediatek/mt8189` directory contains `scp.img`.

Interpretation and limits:

- This is stronger evidence than device-tree-only detection: the Mali platform device is bound to the `mali` driver and exposes the `mali0` interface.
- The observed driver is the ARM Mali kbase kernel interface, not Panfrost. Do not assume that a standard upstream Mesa Panfrost stack applies.
- These observations do **not** yet prove working userspace OpenGL ES, EGL, Vulkan, Mesa integration, Gamescope, or Steam.
- The `renderD128` node is exposed by the MediaTek DRM device; its presence alone does not establish that it is a Mesa-compatible render node for the Mali GPU.
- The `dmesg` query was denied with `Operation not permitted`; no kernel-log conclusions are drawn from it.
- The firmware listing is limited to the inspected MT8189 directory and is not a complete firmware inventory.

Next read-only checks should identify the Mali GPU model/version from its sysfs information, inspect the DRM device's driver and uevent metadata, and determine whether a matching userspace EGL/GLES/Vulkan stack is available. Do not attempt to load a different GPU driver or replace the ChromeOS kernel as part of these checks.

## Phase 2 hardware gate

The following cannot be truthfully marked complete by repository work alone:

1. Capture the running device's kernel and DTB inventory.
2. Match the rootfs to the exact kernel module ABI.
3. Review the signed kernel payload and partition metadata.
4. Assemble a USB image with a reviewed, USB-only writer.
5. Boot it on the physical CM1406 and test peripherals.
6. Verify ChromeOS remains bootable after removing the USB and document recovery.

Until those tests pass, the Phase 2 output remains a rootfs artifact, not a bootable system image.
