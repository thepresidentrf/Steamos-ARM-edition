# Development Roadmap

Status legend: [x] repository/build work completed; [ ] outstanding; hardware gates require physical CM1406 testing.

## Phase 0 — Baseline and provenance

- [x] Identify the reference Tarkin ARM project and record its release, commit and license.
- [ ] Compare the reference USB image with the user's previously working setup.
- [ ] Produce a reproducible inventory of kernel, DTB, firmware and graphics components.

## Phase 1 — Product and technical foundation

- [x] Define SteamOS ARM Edition as an independent ARM64 gaming OS, not an official Valve release.
- [x] Fix target architecture (AArch64) and initial device (ASUS CM1406 / google,tarkin).
- [x] Select minimal Debian stable ARM64 as the initial userspace foundation.
- [x] Separate board boot support from the generic ARM64 root filesystem.
- [x] Define Desktop Mode (KDE Plasma) and a separate controller-first Gaming Mode.
- [x] Define USB-only development and internal ChromeOS storage protection rules.
- [x] Create target metadata, package manifest, documentation and CI validation.
- [x] Complete repository-level Phase 1 acceptance checks.

**Phase 1 exit gate:** design baseline and repository validation are complete. No physical boot claim is made.

## Phase 2 — ARM64 base system build

- [x] Implement an ARM64 rootfs builder using Debian Bookworm and Docker ARM64 emulation.
- [x] Install the reviewed base package manifest in an ARM64 userspace.
- [x] Apply SteamOS ARM Edition identity, hostname and locked default accounts.
- [x] Export a compressed ARM64 rootfs artifact.
- [x] Generate provenance manifest with source commit, base image ID and package-manifest hash.
- [x] Generate SHA-256 checksums.
- [x] Add artifact integrity, architecture metadata and contents validation.
- [x] Add GitHub Actions workflow to build, validate and publish the rootfs artifact.
- [x] Add local Makefile targets for building and validating Phase 2.
- [x] Audit the pinned upstream CM1406 board-support reference and record its limitations.
- [x] Add a read-only CM1406 inventory collector for the actual device.
- [x] Confirm a successful GitHub Actions build and downloadable artifact (Build #8, 2026-12-17).
- [ ] Audit and pin CM1406 kernel, DTB, modules, firmware and Depthcharge-compatible boot assets.
- [ ] Document and validate the CM1406 USB boot payload and partition layout.
- [ ] Boot on physical CM1406 and test peripherals/recovery.

**Phase 2 software-build deliverable:** completed and CI-validated ARM64 root filesystem with provenance and checksums. **Phase 2 hardware integration is still open:** this artifact is explicitly not a bootable image.

## Phase 3 — Desktop Mode

- [ ] Integrate KDE Plasma and a supported Wayland session.
- [ ] Add reversible desktop configuration, updates, diagnostics and recovery.
- [ ] Verify startup, shutdown, sleep/wake and fallback on device.

## Phase 4 — Gaming Mode and Steam compatibility

- [ ] Verify native ARM64 Steam client availability and dependencies.
- [ ] Verify the Mali-G57 graphics path.
- [ ] Evaluate Gamescope and controller-first session compatibility.
- [ ] Test actual games; do not promise x86/Proton support without evidence.

## Phase 5 — Integration and release

- [ ] Build a reproducible USB image only after board support is reviewed.
- [ ] Add safe installation, checksums, recovery and update workflows.
- [ ] Test repeated physical boots while preserving internal ChromeOS.
- [ ] Publish known limitations and installation instructions.

## Release gate

No artifact is called bootable or stable until it boots repeatedly on the CM1406, preserves internal ChromeOS storage, has a tested recovery route and passes documented hardware checks.
