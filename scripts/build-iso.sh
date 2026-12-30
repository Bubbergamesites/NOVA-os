#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

VERSION="${1:-0.1-dev}"
INSTALL_ISO="${FEDORA_INSTALL_ISO:-}"
OUTPUT_DIR="$ROOT_DIR/build/out"
ISO_NAME="NOVA-OS-${VERSION}-x86_64.iso"

if [[ -z "$INSTALL_ISO" || ! -f "$INSTALL_ISO" ]]; then
  echo "ERROR: Set FEDORA_INSTALL_ISO to the absolute path of a compatible Fedora Anaconda install ISO." >&2
  exit 2
fi

if [[ ! -f installer/nova.ks ]]; then
  echo "ERROR: installer/nova.ks is missing." >&2
  exit 2
fi

command -v livemedia-creator >/dev/null || {
  echo "ERROR: livemedia-creator is not installed." >&2
  exit 2
}

command -v ksvalidator >/dev/null || {
  echo "ERROR: ksvalidator is not installed." >&2
  exit 2
}

ksvalidator installer/nova.ks
mkdir -p "$OUTPUT_DIR"

echo "Building $ISO_NAME"
echo "This uses the virtualized build path. Do not add --no-virt to this script."

sudo livemedia-creator \
  --make-iso \
  --iso="$INSTALL_ISO" \
  --ks="$ROOT_DIR/installer/nova.ks" \
  --resultdir="$OUTPUT_DIR" \
  --iso-only \
  --iso-name="$ISO_NAME"

(
  cd "$OUTPUT_DIR"
  sha256sum "$ISO_NAME" > "${ISO_NAME}.sha256"
)

echo "ISO build finished:"
ls -lh "$OUTPUT_DIR/$ISO_NAME" "$OUTPUT_DIR/${ISO_NAME}.sha256"
