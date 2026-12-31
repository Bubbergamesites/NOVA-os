# NOVA OS — Kubuntu remaster starter

This bundle changes the NOVA ISO builder from the Fedora/Kickstart approach to
a Kubuntu 24.04 live-ISO remaster, following the general method used by BinuxOS.

## What it does

- Downloads the official Kubuntu 24.04 desktop ISO and verifies its SHA256.
- Unpacks `casper/filesystem.squashfs`.
- Customizes the live filesystem in a chroot.
- Adds NOVA OS identity files, a NOVA wallpaper, NOVA logo, and a dark blue/violet palette.
- Rebuilds the SquashFS and bootable ISO.
- Uploads the ISO and checksum as a GitHub Actions artifact.

## Apply using GitHub Desktop

1. Close any editor tabs for files you are replacing.
2. Extract this ZIP into your local `NOVA-os` repository folder, preserving folders.
3. Allow the files to overwrite the existing `.github/workflows/build-iso.yml`.
4. Keep the new `build/` and `branding/` folders.
5. Remove the obsolete Fedora-only file `installer/nova.ks`.
6. Update `README.md` so it no longer describes NOVA as Fedora-based or requires a self-hosted Fedora runner.
7. In GitHub Desktop, review the changed files, commit with message `Switch NOVA to Kubuntu remaster build`, then Push origin.
8. Open GitHub → Actions → **Build NOVA OS ISO** → Run workflow. Leave version at `0.1-dev`.

## Important first-build notes

- This first milestone rebrands the live desktop identity and ISO boot menu. It does
  not yet replace every upstream installer screen, every system dialog, or every
  package metadata string.
- KDE's full custom dock, NOVA Settings, app store, and a bespoke login theme are
  separate milestones. The first goal is a bootable, visibly NOVA desktop.
- The build is resource-intensive and may take 30–90 minutes or longer.
- Test the ISO in a virtual machine before installing it on real hardware.
- The build script only changes files inside the extracted ISO image. It does not
  partition or modify the GitHub runner's disks.
- The workflow uses Kubuntu 24.04 as its base. Do not change the release input
  until the remaster script has been checked against the new ISO layout.
