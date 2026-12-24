# Known limits

[Русская версия](limits.ru.md)

What Duetto cannot do yet, or does worse than you might expect.

## Systems

- Linux needs tmux 3.3 or newer: Ubuntu 24.04+, Debian 12+, Fedora, Arch. macOS needs version 11 or newer.
- Windows works only inside WSL2.
- Duetto does not update itself while a team is running in any folder. The new version comes at the next start.
- The first installation is checked by checksums over HTTPS. The signature of the author is checked from then on, at every update.

## Agents

- Duetto adds no limits on usage and cannot raise yours: every agent spends the subscription or key of its own program.
- A goal can have at most 200 tasks, unless you change `max_tasks_per_goal`.
- `access` is carried out by Claude Code and Codex themselves. Other agents, OpenCode among them, follow their own settings.
- A `generic` agent has no tools for the board. It gets its tasks as text in its terminal.
- All agents work in one folder unless `worktrees` is on. Duetto keeps two agents away from the same file, but a command that an
  agent starts can still change any file.
- Do not sync `.team/` between computers with Dropbox, Syncthing and the like: it holds a live database.

## Phone

- The computer must be on and awake. Nothing is kept on a server, so a sleeping computer does not answer.
- The phone and the computer find each other through public servers that nobody guarantees. Where the network does not let them
  connect directly, everything goes through a relay and is slower: about 50 KB a second, so a video of 50 MB takes some 17 minutes.
  The relay sees only encrypted data.
- On an iPhone and in a browser a download stops while the app is closed and goes on when you come back, if the phone has not
  unloaded the app. The Android app downloads in the background.
- On an iPhone Duetto is a web page on the Home Screen, not an App Store app. It has not been tested on a real iPhone yet.
  Notifications there work only from the Home Screen.
- The Android app is installed from a file, not from Google Play, so Android warns about it.
- Speech recognition on the computer uses one large model (574 MB). With few processor cores the
  text is several seconds late. It needs AVX2, FMA, F16C and BMI2, or ARM with dot product and FP16, and a ready-made
  build of Duetto. On Macs with an Intel processor it has not been tried on a real machine.

## Confirming commands

- Works only on Linux.
- Recognises dangerous commands by their text. It stops mistakes, not a program that hides what it does.
- A phone with full access can do everything you can, but to say yes to these commands it has to check that it is you. The
  app asks for a finger or a face. In a browser the phone chooses the check, and its PIN may be enough.

Found something that is not here? [Tell us](https://github.com/ambartsumov/duetto/issues).
