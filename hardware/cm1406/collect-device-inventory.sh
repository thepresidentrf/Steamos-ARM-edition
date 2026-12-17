#!/usr/bin/env bash
# Read-only CM1406 inventory collector. Does not mount, partition, write disks or change firmware.
set -Eeuo pipefail

OUT="${1:-/var/tmp/steamos-arm-cm1406-inventory.txt}"
mkdir -p "$(dirname "$OUT")"
umask 077
TMP="$(mktemp)"
trap 'rm -f "$TMP"' EXIT

section() { printf '\n===== %s =====\n' "$1" >> "$TMP"; }
safe_file() {
  local f="$1"
  if [[ -r "$f" ]]; then
    tr '\0' ' ' < "$f" | sed 's/[[:space:]]\+/ /g' >> "$TMP"
    printf '\n' >> "$TMP"
  else
    printf 'unavailable: %s\n' "$f" >> "$TMP"
  fi
}

section "IDENTIFICATION"
printf 'collected_at_utc=%s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)" >> "$TMP"
printf 'kernel_release=%s\n' "$(uname -r)" >> "$TMP"
printf 'machine_arch=%s\n' "$(uname -m)" >> "$TMP"
printf 'userspace_arch=%s\n' "$(getconf LONG_BIT 2>/dev/null || echo unknown)-bit\n" >> "$TMP"
printf 'device_model=' >> "$TMP"
safe_file /proc/device-tree/model
printf 'device_compatible=' >> "$TMP"
safe_file /proc/device-tree/compatible

section "STORAGE OVERVIEW (NO SERIALS OR UUIDS)"
if command -v lsblk >/dev/null 2>&1; then
  lsblk -dn -o NAME,SIZE,TYPE,MODEL 2>/dev/null >> "$TMP" || true
else
  echo "lsblk unavailable" >> "$TMP"
fi

section "BOOT AND FIRMWARE READ-ONLY FLAGS"
if command -v crossystem >/dev/null 2>&1; then
  for key in devsw_boot mainfw_type dev_boot_external dev_boot_usb dev_boot_signed_only; do
    value="$(crossystem "$key" 2>/dev/null || true)"
    printf '%s=%s\n' "$key" "${value:-unavailable}" >> "$TMP"
  done
else
  echo "crossystem unavailable" >> "$TMP"
fi
if command -v futility >/dev/null 2>&1; then
  futility --version 2>&1 | head -n 2 >> "$TMP" || true
else
  echo "futility unavailable" >> "$TMP"
fi

section "LOADED MODULE NAMES"
if command -v lsmod >/dev/null 2>&1; then
  lsmod | awk 'NR > 1 {print $1}' | sort -u >> "$TMP"
else
  echo "lsmod unavailable" >> "$TMP"
fi

section "INSTALLED KERNEL MODULE DIRECTORIES"
for d in /lib/modules/* /usr/lib/modules/*; do
  [[ -e "$d" ]] && printf '%s\n' "$d" >> "$TMP"
done

section "MEDIATEK FIRMWARE FILENAMES"
for d in /lib/firmware/mediatek /usr/lib/firmware/mediatek; do
  if [[ -d "$d" ]]; then
    printf '[%s]\n' "$d" >> "$TMP"
    find "$d" -maxdepth 1 -type f -printf '%f\n' 2>/dev/null | sort >> "$TMP"
  fi
done

section "BOOT DIRECTORY FILENAMES"
if [[ -d /boot ]]; then
  find /boot -maxdepth 1 -type f -printf '%f\n' 2>/dev/null | sort >> "$TMP"
else
  echo "/boot unavailable" >> "$TMP"
fi

section "GRAPHICS DEVICE NODES"
for d in /sys/class/drm/card*; do
  [[ -e "$d" ]] || continue
  printf '%s\n' "$d" >> "$TMP"
  [[ -r "$d/device/uevent" ]] && grep -E '^(DRIVER|PCI_ID|MODALIAS)=' "$d/device/uevent" >> "$TMP" || true
done

mv "$TMP" "$OUT"
trap - EXIT
chmod 600 "$OUT" 2>/dev/null || true
printf 'Inventory written to: %s\n' "$OUT"
printf 'This report intentionally omits serial numbers, MAC addresses, disk UUIDs, HWIDs and Wi-Fi credentials.\n'
printf 'The collector is read-only: it does not change firmware flags or storage.\n'
