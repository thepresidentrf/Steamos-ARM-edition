#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$ROOT"

fail() { printf 'FAIL: %s\n' "$*" >&2; exit 1; }
pass() { printf 'PASS: %s\n' "$*"; }

required_files=(
  "README.md"
  "docs/ARCHITECTURE.md"
  "docs/ROADMAP.md"
  "docs/PHASE-1-TECHNICAL-SPEC.md"
  "build/config/cm1406.env"
  "build/config/packages-base.txt"
  "build/scripts/validate-phase1.sh"
)

for file in "${required_files[@]}"; do
  [[ -s "$file" ]] || fail "missing or empty file: $file"
  pass "present: $file"
done

source build/config/cm1406.env
[[ "${TARGET_ARCH:-}" == "aarch64" ]] || fail "TARGET_ARCH must be aarch64"
[[ "${TARGET_BOARD:-}" == "google,tarkin" ]] || fail "unexpected target board"
[[ "${TARGET_BOOT_MEDIUM:-}" == "usb" ]] || fail "initial boot medium must be usb"
[[ "${TARGET_BASE_DISTRO:-}" == "debian" ]] || fail "base distro decision mismatch"
[[ "${TARGET_BASE_ARCH:-}" == "arm64" ]] || fail "base architecture decision mismatch"
pass "target metadata is internally consistent"

grep -q 'SteamOS ARM Edition' README.md || fail "product name missing from README"
grep -q 'not an official Valve' README.md || fail "Valve disclaimer missing from README"
grep -q 'ChromeOS internal storage' docs/PHASE-1-TECHNICAL-SPEC.md || fail "storage safety policy missing"
grep -q 'Gaming Mode' docs/PHASE-1-TECHNICAL-SPEC.md || fail "Gaming Mode scope missing"
grep -q 'Desktop Mode' docs/PHASE-1-TECHNICAL-SPEC.md || fail "Desktop Mode scope missing"
pass "product and safety requirements documented"

if grep -Eiq '(^|[[:space:]])(/dev/mmcblk0|/dev/nvme0n1)([[:space:]]|$)' build/scripts/*.sh; then
  fail "a build helper contains a hard-coded internal disk target"
fi
pass "no hard-coded internal disk target in build helpers"

printf '\nPhase 1 repository validation: SUCCESS\n'
printf 'Note: this validates project configuration, not physical CM1406 bootability.\n'
