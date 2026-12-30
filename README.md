# NOVA OS
Fedora 45 KDE remix (x86_64).

1. Push these files to a GitHub repo (keep the .github folder).
2. Actions > Build NOVA OS > Run workflow.
3. Download the nova-os-iso artifact and test it in a VM with UEFI and 4+ GB RAM.
4. Tag v0.1.0 to create a draft release.

Before sharing publicly: replace Fedora logos and release packages (see Fedora's remix
and trademark guidelines), and set SELinux back to enforcing after verifying labels.

## Privacy defaults
No crash reporting or install counting; KDE feedback and file indexing off; hardened Firefox
with uBlock Origin; per-network MAC addresses; encrypted DNS (Quad9) where the network allows;
no connectivity checks, location service or mDNS; local-only AI.
Turn on disk encryption in the installer.
