# Security

By default (`access = "auto"`) Duetto starts Claude Code and Codex with their own automatic check of risky commands. Agents run as you. Their checks can miss dangerous commands. With `ask`, the agent can prompt for approval. With `full`, Duetto requests unrestricted access. Only your personal settings control this choice. Other agents follow their own settings. Run Duetto only in folders you trust.

A paired device with full access and a plan that allows control can open a terminal as you. Team access still lets someone instruct agents and change project files. Viewers can read conversations and diffs. Review [device permissions](docs/phone.md) before sharing access. Use `team phone list` to check devices, `team phone forget NAME` to revoke one or `team phone off` to stop the service.

The app connection is encrypted end to end (X25519, a pairing secret and AES-256-GCM). Relays can see addresses and traffic volume. Protect the computer's pairing data in `~/.config/team/phone`.

The CLI updater verifies the release signature (Ed25519) and the wheel checksum. On first installation, `install.sh` gets both the wheel and its checksums from GitHub over HTTPS.

To report a vulnerability in Duetto itself, open a
[private security advisory](https://github.com/ambartsumov/duetto/security/advisories/new)
rather than a public issue.
