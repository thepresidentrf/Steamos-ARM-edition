#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)"
OUT="${1:-$ROOT/dist/phase2}"
IMAGE="${STEAMOS_ARM_BASE_IMAGE:-debian:bookworm-slim}"
CONTAINER="steamos-arm-rootfs-$RANDOM-$$"
mkdir -p "$OUT"
OUT="$(cd "$OUT" && pwd)"
cleanup() { docker rm -f "$CONTAINER" >/dev/null 2>&1 || true; }
trap cleanup EXIT

command -v docker >/dev/null || { echo "ERROR: Docker is required." >&2; exit 1; }
command -v sha256sum >/dev/null || { echo "ERROR: sha256sum is required." >&2; exit 1; }

echo "[1/8] Pulling ARM64 base: $IMAGE"
docker pull --platform linux/arm64 "$IMAGE"

echo "[2/8] Starting isolated ARM64 build container"
docker run -d --platform linux/arm64 --name "$CONTAINER" "$IMAGE" sleep infinity >/dev/null

echo "[3/8] Preparing Debian repositories and build policy"
docker exec "$CONTAINER" bash -lc '
set -e
if [ -f /etc/apt/sources.list.d/debian.sources ]; then
  sed -i "s/Components: main/Components: main contrib non-free non-free-firmware/" /etc/apt/sources.list.d/debian.sources
elif [ -f /etc/apt/sources.list ]; then
  sed -i "s/ main$/ main contrib non-free non-free-firmware/" /etc/apt/sources.list
fi
printf "#!/bin/sh\nexit 101\n" > /usr/sbin/policy-rc.d
chmod 755 /usr/sbin/policy-rc.d
apt-get update
'

echo "[4/8] Installing the reviewed ARM64 base package manifest"
docker cp "$ROOT/build/config/packages-base.txt" "$CONTAINER:/tmp/packages-base.txt"
docker exec "$CONTAINER" bash -lc '
set -e
mapfile -t packages < <(grep -Ev "^[[:space:]]*(#|$)" /tmp/packages-base.txt)
DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "${packages[@]}"
'

echo "[5/8] Applying SteamOS ARM Edition base identity"
docker exec "$CONTAINER" bash -lc '
set -e
printf "steamos-arm\n" > /etc/hostname
cat > /etc/hosts <<EOF
127.0.0.1 localhost
127.0.1.1 steamos-arm
::1 localhost ip6-localhost ip6-loopback
EOF
cat > /etc/os-release <<EOF
NAME="SteamOS ARM Edition"
PRETTY_NAME="SteamOS ARM Edition (ARM64 development root filesystem)"
ID=steamos-arm
ID_LIKE=debian
VERSION="0.1.0-dev"
VERSION_ID="0.1.0"
VERSION_CODENAME=bookworm
HOME_URL="https://github.com/thepresidentrf/Steamos-ARM-edition"
EOF
if ! id steam >/dev/null 2>&1; then
  useradd --create-home --shell /bin/bash --groups sudo steam
fi
passwd --lock steam >/dev/null 2>&1 || true
passwd --lock root >/dev/null 2>&1 || true
mkdir -p /etc/steamos-arm
cat > /etc/steamos-arm/build-info <<EOF
PRODUCT=SteamOS ARM Edition
ARCHITECTURE=arm64
BOARD=google,tarkin
BASE=Debian bookworm
BOOTABLE=no
ARTIFACT=rootfs-only
EOF
rm -f /etc/machine-id
: > /etc/machine-id
rm -f /var/lib/dbus/machine-id
ln -s /etc/machine-id /var/lib/dbus/machine-id 2>/dev/null || true
rm -f /etc/ssh/ssh_host_* 2>/dev/null || true
DEBIAN_FRONTEND=noninteractive apt-get clean
rm -rf /var/lib/apt/lists/* /tmp/*
rm -f /usr/sbin/policy-rc.d
'

echo "[6/8] Exporting root filesystem"
docker export "$CONTAINER" -o "$OUT/rootfs.tar"
gzip -n -9 "$OUT/rootfs.tar"
mv "$OUT/rootfs.tar.gz" "$OUT/steamos-arm64-bookworm-rootfs.tar.gz"

echo "[7/8] Writing build provenance"
COMMIT="${GITHUB_SHA:-$(git -C "$ROOT" rev-parse HEAD 2>/dev/null || printf unknown)}"
PACKAGE_HASH="$(sha256sum "$ROOT/build/config/packages-base.txt" | awk '{print $1}')"
IMAGE_ID="$(docker image inspect "$IMAGE" --format '{{.Id}}')"
cat > "$OUT/build-manifest.txt" <<EOF
product=SteamOS ARM Edition
artifact=steamos-arm64-bookworm-rootfs.tar.gz
artifact_type=root-filesystem-only
bootable=false
architecture=arm64
target_board=google,tarkin
target_device=ASUS Chromebook CM1406
base_image=$IMAGE
base_image_id=$IMAGE_ID
debian_release=bookworm
source_commit=$COMMIT
package_manifest_sha256=$PACKAGE_HASH
build_timestamp_utc=$(date -u +%Y-%m-%dT%H:%M:%SZ)
kernel_included=false
device_tree_included=false
depthcharge_payload_included=false
usb_image_included=false
EOF
(
  cd "$OUT"
  sha256sum steamos-arm64-bookworm-rootfs.tar.gz build-manifest.txt > SHA256SUMS
)

echo "[8/8] Build complete"
ls -lh "$OUT/steamos-arm64-bookworm-rootfs.tar.gz" "$OUT/build-manifest.txt" "$OUT/SHA256SUMS"
echo "IMPORTANT: this is an ARM64 root filesystem artifact, not a bootable CM1406 image."
