#!/usr/bin/env bash
# Runs inside the extracted Kubuntu live filesystem.
set -Eeuo pipefail
export DEBIAN_FRONTEND=noninteractive
export HOME=/root
VERSION="${1:-0.1-dev}"

echo "==> Installing NOVA desktop dependencies"
apt-get update
apt-get install -y --no-install-recommends \
  papirus-icon-theme fonts-inter fonts-noto \
  plymouth-theme-spinner sddm-theme-breeze \
  plasma-workspace plasma-desktop

echo "==> Installing NOVA identity"
install -d /usr/share/backgrounds/nova /usr/share/pixmaps/nova \
  /usr/share/nova /etc/skel/.config

install -m 644 /tmp/nova-branding/nova-wallpaper.svg \
  /usr/share/backgrounds/nova/nova-wallpaper.svg
install -m 644 /tmp/nova-branding/nova-logo.svg \
  /usr/share/pixmaps/nova/nova-logo.svg
install -m 644 /tmp/nova-branding/nova.colors \
  /usr/share/nova/nova.colors
printf '%s\n' "$VERSION" > /usr/share/nova/version

# Replace the visible OS identity while preserving Ubuntu's package base and
# compatibility metadata needed by apt and system tools.
cat > /etc/nova-release <<EOF
NOVA OS ${VERSION}
A new way to compute.
EOF
cat > /etc/os-release <<EOF
PRETTY_NAME="NOVA OS ${VERSION}"
NAME="NOVA OS"
VERSION_ID="${VERSION}"
VERSION="${VERSION}"
ID=nova
ID_LIKE="ubuntu debian"
HOME_URL="https://github.com/Bubbergamesites/NOVA-os"
SUPPORT_URL="https://github.com/Bubbergamesites/NOVA-os/issues"
BUG_REPORT_URL="https://github.com/Bubbergamesites/NOVA-os/issues"
UBUNTU_CODENAME=noble
EOF
cat > /etc/issue <<'EOF'
NOVA OS \n \l

A new way to compute.
EOF
cat > /etc/hostname <<'EOF'
nova
EOF

# KDE's system-wide defaults apply to newly created live-session users.
cat > /etc/skel/.config/kdeglobals <<'EOF'
[General]
ColorScheme=NOVA Midnight
Name=NOVA OS
TerminalApplication= konsole

[Icons]
Theme=Papirus-Dark

[KDE]
LookAndFeelPackage=org.kde.breeze.desktop

[WM]
activeBackground=32,39,65
activeForeground=244,246,255
inactiveBackground=24,29,49
inactiveForeground=190,198,224
EOF

cat > /etc/skel/.config/plasmarc <<'EOF'
[Theme]
name=default
EOF

# Put the NOVA wallpaper in the live user's Pictures folder as well.
install -d /etc/skel/Pictures
cp /usr/share/backgrounds/nova/nova-wallpaper.svg /etc/skel/Pictures/NOVA-Wallpaper.svg

# Create a recognizable NOVA shell profile and avoid Kubuntu welcome prompts.
cat > /etc/profile.d/nova.sh <<'EOF'
export NOVA_OS=1
EOF
chmod 644 /etc/profile.d/nova.sh

# Remove the Kubuntu welcome application from autostart if present.
rm -f /etc/xdg/autostart/org.kde.plasma-welcome.desktop \
      /etc/xdg/autostart/kubuntu-welcome.desktop

# Keep the Breeze desktop shell for reliability, but apply NOVA's own palette
# and icon identity. More extensive shell/dock work comes in the next milestone.
apt-get clean
rm -rf /var/lib/apt/lists/*
echo "NOVA OS ${VERSION} branding installed."
