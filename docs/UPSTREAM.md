# Upstream reference and attribution

## CM1406 Arch Linux ARM project

- Repository: https://github.com/codebutnotnerd/boot-arch-linux-on-CM1406-asus-without-using-ssh
- Inspected version: 1.70
- Pinned upstream commit: `d13f95e04ab41c7ae6d71dda7f78e375dffe33a8` (2026-12-11)
- Upstream tree: `edc689e562996674629d355ea6af8bf1a9bedfa4`
- Device reported upstream: `google,tarkin` / MediaTek MT8189 / Mali-G57
- License: MIT (see the upstream repository's LICENSE file)

The upstream project reports a working device-specific Arch Linux ARM USB environment and documents the board support, display, input, Wi-Fi, audio and Mali-G57 graphics integration. Its README and reference guide also list limitations and features that are not confirmed on hardware.

The upstream MIT license requires retaining copyright and permission notices in copies or substantial portions of the software. The upstream notice also credits zoan37 and Lenovo Slim 3 Chromebook Omarchy contributors. Third-party components and assets retain their own licenses.

## Reuse boundary

This repository currently contains design documentation only; no upstream installer or GPU code has been copied. Before code is adapted, record:
- the exact upstream file and revision;
- the license and any third-party notices that apply to that file;
- every ChromeOS-specific assumption and any firmware/storage side effects;
- the tests performed on the CM1406.

Do not copy the full installer as-is: it is designed to run from ChromeOS Developer Mode. It requires ChromeOS-only tools, kernel modules, firmware and signing keys; it writes the chosen USB device and can change firmware boot flags. It is not a generic rootfs/image builder. The SteamOS ARM build workflow must treat it as a reference only until individual components have been audited and separated.
