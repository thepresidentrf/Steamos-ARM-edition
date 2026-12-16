# Upstream reference and attribution

## CM1406 Arch Linux ARM project

- Repository: https://github.com/codebutnotnerd/boot-arch-linux-on-CM1406-asus-without-using-ssh
- Inspected version: 1.70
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

Do not copy the full installer as-is: it is designed to prepare a Chromebook USB installation and includes device/firmware-specific operations that need a separate safety review.
