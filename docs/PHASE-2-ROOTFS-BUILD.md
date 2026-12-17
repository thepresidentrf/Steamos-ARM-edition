# Phase 2 — ARM64 root filesystem build

**Product:** SteamOS ARM Edition  
**Target:** ASUS Chromebook CM1406 / google,tarkin  
**Architecture:** ARM64 / AArch64  
**Base:** Debian Bookworm ARM64  
**Artifact:** compressed root filesystem only

## Verified CI build

The first full ARM64 build completed successfully on 2026-12-17.

- Workflow run: [Build #8](https://github.com/thepresidentrf/Steamos-ARM-edition/actions/runs/50003926033)
- Build, archive validation, manifest checks and checksum verification: passed.
- Uploaded artifact: `steamos-arm64-bookworm-rootfs-099d7a956786c9c0808ecc9fe89821fa6d921259`.
- Artifact size: approximately 71 MiB.
- Retention: 14 days from upload (expires 2026-12-31).

## What the pipeline builds

The workflow creates an ARM64 Debian Bookworm userspace under ARM64 emulation, installs the package manifest in `build/config/packages-base.txt`, applies the project identity, and exports:

- `steamos-arm64-bookworm-rootfs.tar.gz`
- `build-manifest.txt`
- `SHA256SUMS`

The manifest records the base container image ID, source commit, package-manifest hash, build timestamp, target board and explicit bootability flags.

## Build methods

- GitHub Actions: run **Build SteamOS ARM64 root filesystem** manually, or push changes under `build/` to `dev`.
- Local Linux host: install Docker with ARM64 emulation support; run `make -C build phase2-build`.
- Validate an existing output with `make -C build phase2-validate`.

The workflow uses Docker's ARM64 platform with QEMU emulation. It does not write to a physical disk. The archive is gzip-compressed; a separate zstd installation is not required.

## Security and reproducibility

- The build runs in an isolated disposable container.
- Default `steam` and `root` passwords are locked; no password or SSH key is embedded.
- Machine identity and SSH host keys are not baked into the artifact.
- The package manifest and base image identifier are recorded.
- The output is a compressed root filesystem, not a disk image.
- CI permissions are read-only for repository contents.

Debian Bookworm is pinned as the major release, but individual package versions are resolved from the Debian repositories at build time. The build manifest captures the base image ID and package-manifest hash; this is traceability, not a claim of bit-for-bit reproducibility.

## Explicit exclusions

This artifact does **not** contain or prove:
- CM1406-specific kernel or kernel modules;
- the google,tarkin device tree;
- ChromeOS/Depthcharge boot payload;
- validated firmware for all peripherals;
- USB partition table or bootloader;
- KDE Plasma, Gaming Mode, Steam, Gamescope, Proton or Vulkan gaming support.

Do not flash or extract this rootfs directly to the Chromebook. It cannot boot by itself. Phase 2's hardware-integration gates remain open until the exact board assets are audited and tested on the physical CM1406.
