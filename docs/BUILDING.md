# Building NOVA OS

The GitHub Actions workflow `Build NOVA OS ISO` remasters the official Kubuntu
24.04 live desktop image. It verifies the source ISO checksum, customizes the
SquashFS live root filesystem, and rebuilds the bootable ISO with xorriso.

Run it from the repository's **Actions** tab. The output is an Actions artifact;
it is not automatically published as a GitHub Release.
