#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

required_files=(
  "NOVA.txt"
  "README.md"
  "installer/nova.ks"
  "scripts/build-iso.sh"
)

for file in "${required_files[@]}"; do
  if [[ ! -f "$file" ]]; then
    printf 'ERROR: required file missing: %s\n' "$file" >&2
    exit 1
  fi
done

if ! grep -q '^NOVA OS$' NOVA.txt; then
  echo "ERROR: NOVA.txt does not contain the expected project name." >&2
  exit 1
fi

echo "NOVA source validation passed."
