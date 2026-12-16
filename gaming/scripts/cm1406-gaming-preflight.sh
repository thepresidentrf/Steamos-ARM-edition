#!/usr/bin/env bash
# Read-only diagnostic for SteamOS ARM Edition on the ASUS CM1406.
# This script does not install packages, change settings, or write system files.
set -u

section() { printf '\n===== %s =====\n' "$1"; }
have() { command -v "$1" >/dev/null 2>&1; }

section "SYSTEM"
printf 'Architecture: '; uname -m
printf 'Kernel: '; uname -r
printf 'Userland: '; if have getconf; then getconf LONG_BIT; else echo unknown; fi
if [[ -r /proc/device-tree/compatible ]]; then
  printf 'Device compatible: '
  tr '\0' ' ' </proc/device-tree/compatible
  printf '\n'
else
  echo "Device compatible: unavailable"
fi

section "GRAPHICS DEVICES"
if [[ -d /dev/dri ]]; then
  ls -l /dev/dri
else
  echo "/dev/dri is absent"
fi
for f in /sys/class/drm/card*/device/uevent; do
  [[ -r "$f" ]] || continue
  echo "-- $f"
  sed -n '1,12p' "$f"
done

section "GRAPHICS TOOLS"
for c in vulkaninfo eglinfo glxinfo wayland-info; do
  if have "$c"; then printf '%-16s %s\n' "$c" "$(command -v "$c")"; else printf '%-16s %s\n' "$c" "not installed"; fi
done

section "GAMING COMMANDS"
for c in steam gamescope mangohud; do
  if have "$c"; then printf '%-16s %s\n' "$c" "$(command -v "$c")"; else printf '%-16s %s\n' "$c" "not installed"; fi
done
native_steam="$HOME/.local/share/Steam/steamrtarm64/steam"
if [[ -x "$native_steam" ]]; then
  echo "Native ARM64 Steam: found at $native_steam"
else
  echo "Native ARM64 Steam: not found in the default user path"
fi

section "VULKAN ICD FILES"
found=0
for d in /etc/vulkan/icd.d /usr/share/vulkan/icd.d; do
  if [[ -d "$d" ]]; then
    find "$d" -maxdepth 1 -type f -name '*.json' -print
    found=1
  fi
done
(( found )) || echo "No standard Vulkan ICD directory found"

section "PACMAN PACKAGE AVAILABILITY"
if have pacman; then
  pacman-conf Architecture 2>/dev/null | sed 's/^/pacman architecture: /' || true
  for p in steam gamescope mangohud; do
    echo "-- $p"
    pacman -Si "$p" 2>&1 | sed -n '1,9p'
  done
else
  echo "pacman is unavailable"
fi

section "END"
echo "Diagnostic only: no packages installed and no configuration changed."
