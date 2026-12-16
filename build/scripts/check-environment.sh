#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
# shellcheck source=../config/cm1406.env
source "$ROOT/build/config/cm1406.env"

printf '== SteamOS ARM build environment ==\n'
printf 'Target: %s (%s)\n' "$TARGET_NAME" "$TARGET_BOARD"
printf 'Host: %s / %s\n' "$(uname -s)" "$(uname -m)"

if [[ "$(uname -m)" != "aarch64" ]]; then
  printf '[WARN] Host is not ARM64. Native Arch Linux ARM packaging is not available here.\n'
else
  printf '[OK] ARM64 host architecture detected.\n'
fi

missing=()
for tool in bash git make sha256sum tar; do
  command -v "$tool" >/dev/null 2>&1 || missing+=("$tool")
done
if (("${#missing[@]}" == 0)); then
  printf '[OK] Basic build tools are present.\n'
else
  printf '[WARN] Missing basic tools: %s\n' "${missing[*]}"
fi

for path in README.md docs/ARCHITECTURE.md docs/UPSTREAM.md hardware/cm1406/README.md; do
  [[ -f "$ROOT/$path" ]] || { printf '[FAIL] Missing project file: %s\n' "$path"; exit 1; }
done
printf '[OK] Project documentation structure is present.\n'

printf '[INFO] Upstream baseline: %s v%s (%s)\n' \
  "$UPSTREAM_REPOSITORY" "$UPSTREAM_VERSION" "$UPSTREAM_COMMIT"
printf '[INFO] This checker is read-only. It does not download, mount, partition,\n'
printf '       sign, flash, or write to any block device.\n'

if (("${#missing[@]}" != 0)); then
  exit 2
fi
