%include fedora-live-kde.ks

# Permissive while testing: images built on a non-SELinux host may be mislabelled
selinux --permissive
part / --size=16384 --fstype=ext4

%packages
# Games
kpat
kmines
ksudoku
kmahjongg
supertux
supertuxkart
chocolate-doom
freedoom
# Apps
libreoffice
thunderbird
vlc
gimp
inkscape
audacity
obs-studio
keepassxc
kate
okular
gwenview
elisa-player
kcalc
-abrt*
firewalld
firefox
plasma-discover
plasma-discover-flatpak
flatpak
kdialog
python3
ollama
gamemode
gamescope
mangohud
%end

%post --nochroot
cp -r /tmp/nova-files/. "${ANA_INSTALL_PATH:-/mnt/sysroot}/"
%end

%post
chmod 755 /usr/bin/nova-*
mkdir -p /etc/flatpak/remotes.d
curl -fsSL -o /etc/flatpak/remotes.d/flathub.flatpakrepo https://dl.flathub.org/repo/flathub.flatpakrepo
sed -i 's/^PRETTY_NAME=.*/PRETTY_NAME="NOVA OS (based on Fedora Linux)"/; s/^NAME=.*/NAME="NOVA OS"/' /usr/lib/os-release
%end

%post
# Stop Fedora's install-counting ping
sed -i '/^countme=/d; /^\[.*\]/a countme=0' /etc/yum.repos.d/*.repo
# Block unsolicited incoming connections
firewall-offline-cmd --set-default-zone=public
firewall-offline-cmd --zone=public --remove-service=mdns || true
# No location service, no network printer/device announcements
systemctl mask geoclue.service
systemctl disable avahi-daemon.service avahi-daemon.socket || true
%end
