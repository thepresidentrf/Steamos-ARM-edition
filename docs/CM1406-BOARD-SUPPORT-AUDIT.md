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

## Phase 2 hardware gate

The following cannot be truthfully marked complete by repository work alone:

1. Capture the running device's kernel and DTB inventory.
2. Match the rootfs to the exact kernel module ABI.
3. Review the signed kernel payload and partition metadata.
4. Assemble a USB image with a reviewed, USB-only writer.
5. Boot it on the physical CM1406 and test peripherals.
6. Verify ChromeOS remains bootable after removing the USB and document recovery.

Until those tests pass, the Phase 2 output remains a rootfs artifact, not a bootable system image.
