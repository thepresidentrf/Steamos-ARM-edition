# Build system (initial scaffold)

This directory starts the reproducible build workflow for the ASUS CM1406.

## Current strategy

The known-good starting point is the Arch Linux ARM USB system maintained by
[codebutnotnerd](https://github.com/codebutnotnerd/boot-arch-linux-on-CM1406-asus-without-using-ssh),
not a generic ARM image. Its v1.70 installer is designed to run on ChromeOS and
uses ChromeOS-specific tools, signing keys, kernel modules and firmware. It also
writes the selected USB disk and changes firmware boot flags. It must not be
run from Crostini or reused as a generic image builder.

We will therefore separate the work into:

1. **Source pinning** — record the exact upstream revision and license.
2. **Hardware integration** — identify the minimum kernel, firmware, device-tree,
   audio, input and Mali userspace pieces required by the CM1406.
3. **Root filesystem assembly** — create a reproducible Arch Linux ARM rootfs
   from pinned inputs, without writing to block devices.
4. **Boot integration** — adapt the proven ChromeOS/vboot boot chain only after
   its required signing and kernel inputs are understood.
5. **Image packaging** — produce a regular image file as a build artifact.
   Writing that image to a USB drive will be a separate, explicitly confirmed
   operation and is not implemented here.

## Commands

From the repository root:

```sh
make -C build help
make -C build inspect
make -C build validate
```

These commands are read-only. They do not download packages, mount filesystems,
change firmware, or write to disks.

## Current limitations

- No bootable image is produced yet.
- Crostini's Debian kernel and device access are not substitutes for the
  Chromebook's ChromeOS kernel, modules, vboot signing keys or firmware.
- The upstream installer is not a build script and must not be executed as part
  of this workflow.
- Steam, Gamescope, Proton and x86 game compatibility remain separate
  feasibility gates for this ARM64 GPU.

Never run a future image-writing command against the Chromebook's internal
storage. ChromeOS must remain intact; all early testing is USB-only.
