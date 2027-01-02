# Known limits

[Русская версия](limits.ru.md)

What Duetto cannot do yet, or does worse than you might expect.

## Plans

| Plan | Agents per team | Teams running at once | Computers |
|---|---|---|---|
| Free | 1 | 1 | 1 |
| Solo | 1 | 1 | 3 |
| Pro | Unlimited | 2 | 5 |
| Max | Unlimited | Unlimited | 10 |

Free includes viewing work and approving commands from the phone. Phone control, schedules and morning summaries start with Solo.
If you have several agents configured, Free and Solo start only the lead. A plan change leaves running agents at work.
If your plan becomes smaller while more teams are open, the extra ones wait: nothing is closed and everything can be read. Those open longest go on. To go on in another one, resume it.

The standard Pro trial lasts 14 days. Accounts created before 2027 get 30 days, and some invitations qualify for 60 days.
Paid features work offline for up to 14 days after the last check, while the plan remains valid.

## Systems

- Linux needs tmux 3.3 or newer: Ubuntu 24.04+, Debian 12+, Fedora, Arch. macOS needs version 11 or newer.
- Running a team on Windows requires WSL2. The Windows app can connect to a team on another computer.
- Duetto does not update itself while a team is running in any folder. The new version comes at the next start.
- The first installation is checked by checksums over HTTPS. The signature of the author is checked from then on, at every update.

## Agents

- Each agent uses its own program’s subscription or API key. A Duetto plan cannot raise those usage limits.
- A goal can have at most 200 tasks, unless you change `max_tasks_per_goal`.
- `access` is carried out by Claude Code and Codex themselves. Other agents, OpenCode among them, follow their own settings.
- A `generic` agent has no tools for the board. It gets its tasks as text in its terminal.
- All agents work in one folder unless `worktrees` is on. Duetto keeps two agents away from the same file, but a command that an
  agent starts can still change any file.
- Do not sync `.team/` between computers with Dropbox, Syncthing and the like: it holds a live database.

## Departments

- All departments are teams of one computer. How many of them work at the same time depends on the plan, see above.
- An order becomes a goal, so it waits while the team is stopped or busy with another goal.
- Each department spends the limits of its own agents. An order to all of them wakes all of them.
- Departments can pass a matter on through three of them, with at most eight orders and two questions to each other. After that they ask you.
- The house needs WebGL 2. It is checked on Linux with an NVIDIA card; the other views do not depend on it.

## Phone

- The computer must be on and awake. The team runs on that computer.
- The phone and the computer find each other through public servers that nobody guarantees. Where the network does not let them
  connect directly, everything goes through a relay and is slower: about 50 KB a second, so a video of 50 MB takes some 17 minutes.
  The relay sees only encrypted data.
- On an iPhone and in a browser a download stops while the app is closed and goes on when you come back, if the phone has not
  unloaded the app. The Android app downloads in the background.
- On an iPhone Duetto is a web page on the Home Screen, not an App Store app. It has not been tested on a real iPhone yet.
  Notifications there work only from the Home Screen.
- The Android app is installed from a file, not from Google Play, so Android warns about it.
- Dictation recognises the languages you have downloaded, about 33 MB for a language or a group of them. In the browser, on real
  phones and on Macs it is new: it has been tried in Chromium on Linux with recorded speech.

## Confirming commands

- Works only on Linux.
- Recognises dangerous commands by their text. It stops mistakes, not a program that hides what it does.
- A phone with full access can do everything you can, but to say yes to these commands it has to check that it is you. The
  app asks for a finger or a face. In a browser the phone chooses the check, and its PIN may be enough.

Found something that is not here? [Tell us](https://github.com/ambartsumov/duetto/issues).
