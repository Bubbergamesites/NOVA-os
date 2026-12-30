# NOVA OS development notes

## Branches

- `main`: stable, reviewed source
- `develop`: integration branch
- `feature/<name>`: individual features

## First CI run

The CI workflow runs automatically after the first push to `main`. It checks required files, Bash syntax, ShellCheck, and the repository validation script.

## Manual ISO build

1. Prepare a disposable Fedora builder VM.
2. Install Lorax, Anaconda/Kickstart validation tools, and QEMU/KVM/libvirt.
3. Register it as a self-hosted GitHub Actions runner with label `nova-iso-builder`.
4. Configure `FEDORA_INSTALL_ISO` in the runner service environment.
5. Validate `installer/nova.ks` against the exact target Fedora release.
6. In GitHub, open Actions → Build NOVA OS ISO → Run workflow.

Do not enable public pull-request workflows to run on the self-hosted ISO builder. Keep the ISO workflow `workflow_dispatch` only until runner isolation and permissions have been reviewed.
