#!/usr/bin/env bash
set -euo pipefail
VER="${FEDORA_VERSION:-45}"

dnf install -y lorax-lmc-novirt anaconda-tui pykickstart spin-kickstarts

BASE=/usr/share/spin-kickstarts
[ -f "$BASE/fedora-live-kde.ks" ] || { echo "fedora-live-kde.ks missing:"; ls "$BASE"; exit 1; }

rm -rf /tmp/ks /tmp/nova-files /var/tmp/lmc
cp -r "$BASE" /tmp/ks
cp build/nova.ks /tmp/ks/
cp -r files /tmp/nova-files
ksflatten -c /tmp/ks/nova.ks -o /tmp/nova-flat.ks -v "F$VER"
ksvalidator -v "F$VER" /tmp/nova-flat.ks

for p in $(sed -n "/^%packages/,/^%end/p" build/nova.ks | grep -v "^[%#@-]"); do
  [ -n "$(dnf repoquery --quiet "$p")" ] || { echo "No such package: $p"; exit 1; }
done

mkdir -p out/logs
trap 'cp -f ./*.log out/logs/ 2>/dev/null || true; chmod -R a+rwX out' EXIT

livemedia-creator --make-iso --no-virt \
  --ks /tmp/nova-flat.ks \
  --releasever "$VER" \
  --project "NOVA OS" \
  --volid NOVA-OS \
  --iso-only --iso-name "nova-os-$VER-x86_64.iso" \
  --resultdir /var/tmp/lmc \
  --logfile "$PWD/out/logs/livemedia.log"

cp /var/tmp/lmc/*.iso out/
(cd out && sha256sum ./*.iso > SHA256SUMS)
