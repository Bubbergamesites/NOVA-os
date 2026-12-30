
#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

VERSION="${1:-0.1-dev}"
INSTALL_ISO="${FEDORA_INSTALL_ISO:-}"
BUILD_MODE="${NOVA_BUILD_MODE:-virt}"
OUTPUT_DIR="$ROOT_DIR/build/out"
ISO_NAME="NOVA-OS-${VERSION}-x86_64.iso"

if [[ -z "$INSTALL_ISO" || ! -f "$INSTALL_ISO" ]]; then
  echo "ERROR: Fedora install ISO missing." >&2
  exit 2
fi

command -v livemedia-creator >/dev/null
command -v ksvalidator >/dev/null

ksvalidator installer/nova.ks
mkdir -p "$OUTPUT_DIR"

LMC_ARGS=(
  --make-iso
  --iso="$INSTALL_ISO"
  --ks="$ROOT_DIR/installer/nova.ks"
  --resultdir="$OUTPUT_DIR"
  --iso-only
  --iso-name="$ISO_NAME"
)

case "$BUILD_MODE" in
  no-virt)
    LMC_ARGS+=(--no-virt)
    livemedia-creator "${LMC_ARGS[@]}"
    ;;
  virt)
    if [[ "$EUID" -eq 0 ]]; then
      livemedia-creator "${LMC_ARGS[@]}"
    else
      sudo livemedia-creator "${LMC_ARGS[@]}"
    fi
    ;;
  *)
    echo "Invalid NOVA_BUILD_MODE: $BUILD_MODE" >&2
    exit 2
    ;;
esac

(
  cd "$OUTPUT_DIR"
  sha256sum "$ISO_NAME" > "${ISO_NAME}.sha256"
)

ls -lh "$OUTPUT_DIR/$ISO_NAME" "$OUTPUT_DIR/${ISO_NAME}.sha256"
