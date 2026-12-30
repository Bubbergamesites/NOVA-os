# NOVA OS Kickstart starter configuration.
# This is a draft for the ISO pipeline. Validate against the exact Fedora
# release and test in a disposable VM before using it for any real install.
# The partitioning directives below are intended for the isolated image
# created by livemedia-creator, not for running directly on your PC.

#version=F45
text
lang en_US.UTF-8
keyboard --xlayouts='us'
timezone UTC --utc
rootpw --lock
reboot

zerombr
clearpart --all --initlabel
autopart --type=btrfs
bootloader --timeout=3

network --bootproto=dhcp --device=link --activate

%packages
@^kde-desktop-environment
%end
