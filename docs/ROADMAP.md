# Development Roadmap

Status legend: [x] repository work completed; [ ] not yet completed; hardware gates require physical CM1406 testing.

## Phase 0 — Baseline and provenance

- [x] Identify the reference Tarkin Arch ARM project.
- [x] Record its documented target board and hardware support claims.
- [x] Record the reference release/commit and license terms (v1.70, d13f95e, MIT).
- [ ] Compare the reference USB image with the user's previously working setup.
- [ ] Produce a reproducible inventory of kernel, DTB, firmware and graphics components.

## Phase 1 — Product and technical foundation

- [x] Define SteamOS ARM Edition as an independent ARM64 gaming OS, not an official Valve release.
- [x] Fix the target architecture (AArch64) and initial device (ASUS CM1406 / google,tarkin).
- [x] Select minimal Debian stable ARM64 as the initial userspace foundation.
- [x] Separate board boot support from the generic ARM64 root filesystem.
- [x] Define Desktop Mode (KDE Plasma) and a separate controller-first Gaming Mode.
- [x] Define USB-only development and internal ChromeOS storage protection rules.
- [x] Create the base package manifest and machine-readable target metadata.
- [x] Document repository structure, build provenance and release gates.
- [x] Add an automated GitHub Actions validation workflow.
- [x] Add a local validation script for Phase 1 configuration and safety rules.
- [x] Obtain a successful GitHub Actions run for the Phase 1 validation workflow (run #8, all steps successful).

**Phase 1 exit gate:** the repository validation workflow passes. This completes the design and build-preparation phase; it does not claim that the Chromebook has booted the new system.

## Phase 2 — ARM64 base and CM1406 board integration

- [ ] Build a reproducible minimal ARM64 root filesystem in GitHub Actions.
- [ ] Pin the Debian release, package versions where practical and package manifest hash.
- [ ] Audit and pin CM1406 kernel, DTB, modules, firmware and Depthcharge-compatible boot assets.
- [ ] Document the USB partition layout and boot payload.
- [ ] Assemble a non-destructive test USB image only after board integration is reproducible.
- [ ] Boot the image on the physical CM1406 while preserving internal ChromeOS storage.
- [ ] Verify display, keyboard, touchpad, Wi-Fi, Bluetooth, audio, storage and power behavior.
- [ ] Record recovery steps and known limitations.

## Phase 3 — Desktop Mode

- [ ] Integrate KDE Plasma and a supported Wayland session.
- [ ] Add a branded but reversible desktop configuration.
- [ ] Add system update, diagnostics and recovery commands.
- [ ] Verify startup, shutdown, sleep/wake and fallback behavior on the device.

## Phase 4 — Gaming Mode and Steam compatibility

- [ ] Verify native ARM64 Steam client availability and dependencies.
- [ ] Verify the Mali-G57 graphics path required by the client.
- [ ] Evaluate Gamescope build and runtime compatibility on ARM64.
- [ ] Prototype a dedicated controller-first session.
- [ ] Add clean switching between Desktop Mode and Gaming Mode.
- [ ] Test actual games and document compatibility honestly; do not promise x86/Proton support without evidence.

## Phase 5 — Integration and release

- [ ] Build a reproducible USB image with checksums and a build manifest.
- [ ] Add a safe session selector and recovery fallback.
- [ ] Test upgrades and recovery from a second USB image.
- [ ] Publish installation instructions, known limitations and recovery guidance.
- [ ] Mark a release stable only after repeated physical CM1406 tests.

## Release gate

No image is called stable until it boots repeatedly on the CM1406, preserves the internal ChromeOS installation, has a tested recovery route and passes the hardware checks documented for that release.
