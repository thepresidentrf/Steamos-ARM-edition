# Development Roadmap

Status legend: `planned`, `in progress`, `blocked`, `tested on CM1406`.

## Phase 0 — Baseline and provenance
- [x] Identify the reference Tarkin Arch ARM project.
- [x] Confirm its documented target board and hardware support.
- [x] Record its exact release/commit and MIT license terms (`v1.70`, `d13f95e`).
- [ ] Compare the reference USB image with the user's known-working setup.
- [ ] Create a reproducible inventory of kernel, DTB, firmware and graphics components.

## Phase 1 — Reproducible ARM base
- [ ] Define a minimal Arch Linux ARM64 root filesystem for the CM1406.
- [ ] Separate generic ARM packages from Tarkin-specific files.
- [x] Add a read-only build scaffold, CM1406 metadata manifest and environment checker (no image writer).
- [ ] Verify boot from USB while ChromeOS remains intact.
- [ ] Verify network, display, input and audio on the actual device.

## Phase 2 — Desktop Mode
- [ ] Select and document the desktop session.
- [ ] Add a branded but reversible desktop configuration.
- [ ] Add system update and diagnostic commands.
- [ ] Verify clean startup, shutdown and recovery.

## Phase 3 — Gaming Mode feasibility
- [x] Add a read-only CM1406 gaming preflight diagnostic.
- [x] Add a guarded Steam gamepad-UI launcher (requires an already installed ARM64 Steam client).
- [x] Identify Valve's public-beta native ARM64 Steam client and a documented Armbian integration reference.\n- [ ] Adapt and verify a non-destructive native client bootstrap for Tarkin.
- [ ] Verify required graphics APIs and Vulkan behavior on the Mali-G57.
- [ ] Test Gamescope availability/build compatibility on ARM64.
- [ ] Prototype a dedicated controller-friendly session.
- [ ] Document game compatibility honestly; no x86/Proton promises.

## Phase 4 — Integration and release
- [ ] Add session selection and safe fallback.
- [ ] Build a USB image reproducibly.
- [ ] Test upgrades and recovery from a second USB image.
- [ ] Publish known limitations, checksums and installation instructions.

## Release gate

No image is called stable until it boots repeatedly on the CM1406, preserves the internal ChromeOS installation, has a tested recovery route, and passes the hardware checks documented for that release.
