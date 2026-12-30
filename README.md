# NOVA OS

**A new way to compute.**

NOVA OS is a Fedora KDE-based Linux distribution project with a macOS-inspired visual polish and Windows-style ease of use.

## Current milestone: 0.1-dev

- Fedora KDE foundation
- Blue / purple NOVA Midnight visual identity
- Custom dock and launcher (planned)
- Manual ISO build pipeline (requires a dedicated Fedora runner)
- Automatic source validation on pushes and pull requests

## Repository layout

```text
.github/workflows/   GitHub Actions workflows
branding/            Logos, wallpapers, icons and sounds
desktop/             Dock, launcher, widgets and themes
applications/        NOVA applications
installer/           Kickstart configuration
scripts/             Validation and ISO build scripts
tests/               Automated tests
docs/                Developer documentation
```

## Development on Windows 11

You can edit the repository on Windows with Git for Windows and VS Code. The ISO build itself runs on a dedicated Fedora Linux machine/VM registered as a **self-hosted GitHub Actions runner** with the labels:

- `self-hosted`
- `linux`
- `x64`
- `nova-iso-builder`

Do not register a self-hosted runner on a machine containing sensitive data if untrusted contributors can submit code. The ISO job executes repository code with elevated build permissions.

## GitHub Actions

- `CI` runs automatically on pushes and pull requests to `main` and `develop`.
- `Build NOVA ISO` is manually triggered from the Actions tab.
- The ISO job is intentionally routed to the dedicated Fedora runner. It will not run until that runner is installed and configured.

## ISO builder prerequisites

On a dedicated Fedora build VM (not your everyday Windows host):

```bash
sudo dnf install -y lorax lorax-lmc-virt pykickstart qemu-kvm libvirt-daemon-kvm libvirt-client
sudo systemctl enable --now libvirtd
```

The runner environment must define `FEDORA_INSTALL_ISO` as the absolute path to a Fedora Anaconda installation/boot ISO compatible with the selected Fedora release. The Kickstart file must be validated and tested before making public release builds.

The `livemedia-creator` process uses Anaconda and Kickstart. Its documentation recommends using an isolated build environment; do not use `--no-virt` casually because it runs Anaconda directly on the builder host.

## License

Undecided. Do not add a license file until the project owner chooses a license. Without a license, others generally do not receive permission to reuse, modify, or distribute the project's original code.
