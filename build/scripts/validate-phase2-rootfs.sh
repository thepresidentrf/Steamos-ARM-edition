#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT="${1:-$ROOT/dist/phase2}"
ARCHIVE="$OUT/steamos-arm64-bookworm-rootfs.tar.gz"
MANIFEST="$OUT/build-manifest.txt"
fail(){ echo "FAIL: $*" >&2; exit 1; }
pass(){ echo "PASS: $*"; }
[[ -s "$ARCHIVE" ]] || fail "rootfs archive missing"
[[ -s "$MANIFEST" ]] || fail "build manifest missing"
command -v gzip >/dev/null || fail "gzip missing"
gzip -t "$ARCHIVE"
pass "rootfs archive integrity"
grep -qx 'architecture=arm64' "$MANIFEST" || fail "wrong architecture"
grep -qx 'bootable=false' "$MANIFEST" || fail "artifact must not be labelled bootable"
grep -qx 'artifact_type=root-filesystem-only' "$MANIFEST" || fail "wrong artifact type"
grep -qx 'target_board=google,tarkin' "$MANIFEST" || fail "wrong target board"
grep -qx 'kernel_included=false' "$MANIFEST" || fail "kernel status missing"
grep -qx 'device_tree_included=false' "$MANIFEST" || fail "DTB status missing"
grep -qx 'depthcharge_payload_included=false' "$MANIFEST" || fail "boot payload status missing"
pass "manifest explicitly marks the artifact as non-bootable"
tar -tzf "$ARCHIVE" > "$OUT/rootfs-file-list.txt"
grep -qx 'etc/os-release' "$OUT/rootfs-file-list.txt" || fail "os-release missing"
grep -qx 'usr/bin/dpkg' "$OUT/rootfs-file-list.txt" || fail "dpkg missing"
pass "rootfs contains expected Debian userspace paths"
(
 cd "$OUT"
 sha256sum -c SHA256SUMS
)
pass "checksums verified"
echo "Phase 2 rootfs validation: SUCCESS (not a bootable device image)"
