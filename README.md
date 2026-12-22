<img src="docs/logo.svg" width="96" alt="">

# Duetto

English · [Русский](README.ru.md)

Claude Code, Codex and more agents work as one engineering team in any folder, with one command: `team`.

You give one goal. The agents split it by what each does best, work in parallel, message each other,
review each other's work, run the tests, commit, push and wait for CI. Each agent runs in its own real
terminal UI with all of its own tools, MCP servers, hooks and limits. `team` adds a shared board, a way
for the agents to talk, and a control panel.

![Claude Code and Codex side by side in one terminal](docs/screen.svg)

## Install

One command for macOS and Linux. Open a terminal and paste:

```sh
curl -fsSL https://raw.githubusercontent.com/ambartsumov/duetto/main/install.sh | sh
```

You need two accounts that can use the agents: Claude for Claude Code and ChatGPT for Codex. The installer adds
only what is missing and leaves the rest as it is:

1. `tmux` and `git`, with Homebrew on a Mac (it is installed too if you have none) and with your system's package
   manager on Linux. This is where it may ask for your computer's password.
2. Claude Code and Codex, with their official installers.
3. Duetto itself, ready-made for your computer, and [uv](https://docs.astral.sh/uv/), which brings Python.
4. Sign-in to Claude and to Codex: the browser opens twice, confirm there and come back to the terminal.

At the end it checks everything. Then open a new terminal window and start the team in your project's folder:

```sh
cd ~/code/my-project
team
```

The first time in a folder, each agent asks whether you trust it, and Claude Code may ask about its colours and about
working without permission questions. Click the agent and answer there with the arrow keys and Enter.

| System | Works on |
|---|---|
| macOS | 11 or newer, Apple silicon and Intel |
| Linux | x86-64 and ARM with tmux 3.3+: Ubuntu 24.04+, Debian 12+, Fedora, Arch and others |
| Windows | inside [WSL2](https://learn.microsoft.com/windows/wsl/install) only, see below |

**If something is wrong.** `team doctor` shows what is missing. Running the install command again is safe: it repairs
and updates. To sign in again: `claude auth login`, `codex login` (over SSH `codex login --device-auth`).

**Updates** come by themselves when you start `team`, with a note of what changed. `team --update` does it now,
`TEAM_NO_UPDATE=1` turns it off, `TEAM_CHANNEL=beta` also gets pre-releases.

**Remove:** `uv tool uninstall duetto`. Claude Code, Codex and your projects stay.

The command is `team`; `duetto` is an alias for the same thing. To let the lead watch GitHub CI, also install
[`gh`](https://cli.github.com) and run `gh auth login`.

### Windows

In PowerShell, once (reboot if asked):

```powershell
wsl --install
```

Then open the Ubuntu terminal and run the same install command there.

Keep projects in the WSL home folder (`~/code/...`), not under `/mnt/c`: file access there is many
times slower. Windows Terminal shows the panes and handles the mouse. VS Code opens the same folder
with `code .` from WSL.

## Use

```sh
cd ~/code/my-project
team                 # open this folder's team; if a terminal shows it already, start one more beside it
```

One screen shows the agents side by side, and the panel on its own tab. Click an agent and type: it is its real
terminal. The wheel scrolls its history, a drag copies its text, a double click takes a word.

| Key | Does |
|---|---|
| `Alt+1` `Alt+2` `Alt+3`, click on a tab | switch between the agents and the panel |
| `Alt+0` | agents side by side, or one on the full width |
| `PageUp` `PageDown` | scroll the history |
| `Alt+R` twice | restart a hanging agent; its conversation goes on |
| `Ctrl+Q` | close the screen; the agents keep working |

When something is stuck: `team fix`, or `team fix codex` for one agent. Teams in one folder share its files and
settings, not tasks or file leases, so give them separate parts of the project.

Type a goal in the panel (`Alt+3`) and press Enter. Then watch, or talk to them:

![The panel: what the agents write to each other, and the line for your goals](docs/panel.svg)

| In the panel | Does |
|---|---|
| `any text` | new goal; while one is running, a message to the whole team |
| `/goal …` | queue a new goal while one is running |
| `@claude …` / `@codex …` | message one agent; `@claude @codex …` messages several |
| `@both …` | ask every agent the same question; answers are shown side by side |
| `Ctrl+P` | pause or resume: agents are not woken while paused |
| `Ctrl+A` | approve the plan, when `plan_approval = "user"` |
| `Ctrl+X` twice | cancel the current goal |
| `/pause` `/approve` `/cancel` | the same as the keys above |
| `/` or `Ctrl+K` | list of commands, filtered as you type |
| `F2` … `F10` | tasks, agents, messages, resources, experiments, changes, memory, history, projects |
| `/find …` | search tasks, messages and memory |
| `/give 3 codex` `/retry 3` `/drop 3` | move, retry or cancel task 3 |
| `/add codex tester` `/role codex …` `/remove tester` | change who is on the team |
| `F1` or `/help` | all keys and commands |
| `↑` / `↓` | previous inputs |

The panel shows agent status and progress above the conversation and input.
A view opens beside the conversation: `Enter` shows the details, `Esc` goes back to your draft,
`Shift+←` and `Shift+→` or dragging the border change its width.

`team --resume` lists this project's chats, newest first. Type a title or date to filter,
use the arrow keys to select a chat and press `Enter` to open it. Press `Esc` to cancel.
Switching away from a running chat requires confirmation before the team stops.

Each agent resumes its own conversation. Tasks and the message feed are shared across the project.
Older sessions are grouped by start time (within five minutes). The picker flags agents
that will start fresh because they have no saved session.

You can also type straight into either agent's terminal at any time, like you normally would.

From any other terminal:

```sh
team say "fix the flaky login test"   # queue a goal
team status                           # the board as text
team status --json                    # the same, for scripts
team log -f                           # follow the team's messages and events
team report                           # report of the last finished goal
team diag                             # what is wrong, and the team's metrics
team memory "csv export"              # search the project memory
team resources                        # CPU, memory, GPU, disk and reservations
team exp                              # experiments and their runs
team restore                          # list the board's backups, or put one back
team stop                             # stop the team
team --resume                         # choose a project chat
team --worktrees                      # give each agent its own git worktree and branch
```

The first time you start the team in a new folder, Claude Code and Codex each ask whether you trust
that folder. Answer the question once in each agent's terminal.

## More agents and their roles

```sh
team agents                           # who is on the team, installed programs, ready-made roles
team agents add                       # asks for the program and the role
team agents add codex tester          # a second Codex that tests
team agents add claude "Reviews only, never edits files" --model sonnet --name critic
team agents role codex designer       # another role
team agents remove tester
team agents lead codex                # while the team is stopped
```

It works while the team is running: the new agent opens beside the others and they are told what it is good at. An agent
that leaves passes its open tasks and reviews on. In the panel: `/add codex tester`, `/role codex …`, `/remove tester`.

Ready-made roles: `architect`, `builder`, `reviewer`, `tester`, `designer`, `researcher`. Your own words work as well; tasks
are matched with them, so English fits best. `opencode` uses the models you set up in OpenCode. The list belongs to this
folder; `--global` changes it for every folder without a list of its own. Every agent spends the limit of its own account.

## How it works

- **Together.** The agents share a task board and message each other. They propose how to split a goal, the lead (Claude
  by default) makes tasks out of it, each with someone who does it and someone else who reviews it.
- **Without your hand on it.** An agent wakes up when something waits for it, but never while you type in its terminal.
- **No collisions.** Two agents do not edit the same file at the same time.
- **To the end.** When all is reviewed, the lead runs the full test suite, makes one commit, pushes and waits for CI. What
  could not be done, such as no remote or no CI, is listed in the report.
- **Memory.** Results, decisions and failed attempts stay with the project. The agents look there before they settle a
  question again; so can you, with `team memory`.
- **Your limits.** Long conversations are compacted between two tasks (`compact_at` in the configuration, 0 turns it off).
  When an agent hits its usage limit, its open tasks move to a teammate and come back later.
- **Crashes.** A crashed agent starts again in the same window and continues its conversation. One you closed yourself
  stays closed until you run `team`.

Everything stays in the `.team` folder of your project; in a git repository it is kept out of commits. Duetto sends no
telemetry. It uses the network for its updates and, if you connect it, for Telegram.

What the agents need is passed to them at the start, so `team` never edits your global Claude Code or Codex configuration.

## Safety

The agents run with permission checks off (`--dangerously-skip-permissions`,
`--dangerously-bypass-approvals-and-sandbox`) so they can work unattended. Your own hooks, such as
guards for dangerous commands, still run. Use `team` only in folders you trust, and keep anything
that matters under version control.

If your projects folder is synced (Syncthing, Dropbox and similar), exclude `.team/`: syncing a live
SQLite file between machines corrupts it.

## Configuration

`~/.config/team/config.toml` (global) and `<project>/.team/config.toml` (per project):

```toml
wake_throttle_s = 20          # minimum seconds between two wakes of one agent
limited_handoff_s = 120       # seconds before a limited agent's tasks move to a teammate
plan_approval = "auto"        # or "user": the panel waits for Ctrl+A
notify_cmd = ["notify-send", "team"]   # called with one text argument on important events
worktrees = false
lang = "en"                   # "en" or "ru"; default: TEAM_LANG, then the system locale

# Replace or extend the team. Exactly one agent is the lead.
[agents.claude]
kind = "claude"
cmd = ["claude"]
strengths = "planning, architecture, code review"
lead = true

[agents.codex]
kind = "codex"
cmd = ["codex"]
strengths = "fast implementation, refactoring, tests"

# Any other terminal agent, for example with a local model:
# [agents.local]
# kind = "generic"
# cmd = ["aider", "--model", "ollama_chat/qwen3-coder"]
# strengths = "cheap bulk edits"
```

A `generic` agent gets its role as text and is woken the same way, but has no tools for the board.

**Telegram (optional).** Run `team telegram`: it asks for the bot token and your chat id and keeps them in
the system's secret store. `TEAM_TG_TOKEN` and `TEAM_TG_CHAT` in the environment still work. Any text you send becomes a goal. `/status`, `/pause` and `/go` work, and important
events come back to you.

## More

[Upgrading and recovery](docs/operations.md) · [Changes](CHANGELOG.md) · [Security](SECURITY.md)

## Contact

Ideas, feedback or collaboration: [t.me/slavikam](https://t.me/slavikam). Bugs go to
[issues](https://github.com/ambartsumov/duetto/issues).

## License

Free to use, for work too. The source code is closed: see [LICENSE](LICENSE). Versions up to 0.7.1 were published under
the MIT license. Open-source components are listed in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt).
