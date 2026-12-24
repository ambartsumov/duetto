# Security

By default (`access = "auto"`) Duetto starts Claude Code and Codex with their own automatic check of risky commands. The check
is a model's judgement, not a wall: agents run as you, and a command that passes it can do whatever you can. `ask` makes
commands wait for your answer, `full` turns the checks off. Only your personal settings decide this; a project cannot. OpenCode
and other agents follow their own settings. Run Duetto only in folders you trust.

A phone connected with `team phone` can open a terminal on the computer, so it has the same access as you. Traffic is encrypted
end to end (X25519, a secret shared at pairing, AES-256-GCM); the public relays (`*.relay.n0.iroh.link`) and the address
servers of Google, Cloudflare and Nextcloud see network addresses and the amount of data, never its content. Keys are kept in
`~/.config/team/phone`, readable by you only. `team phone off` closes this way in.

Updates install only what is signed with the release key (Ed25519). The key is kept off GitHub and out of the build servers,
so access to the repository alone is not enough to send you a changed program. The first installation is different:
`install.sh` checks the wheel against the checksums of the release, and both come from GitHub over HTTPS.

To report a vulnerability in Duetto itself, open a
[private security advisory](https://github.com/ambartsumov/duetto/security/advisories/new)
rather than a public issue.
