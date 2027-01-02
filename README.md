<img src="docs/logo.svg" width="96" alt="">

# Duetto

**English** · [Русский](README.ru.md) · [Download](https://duettocode.com/download.html) · [Pricing](https://duettocode.com/pricing.html)

**Give your coding agents one goal.** Start in the terminal, follow progress on your laptop and answer questions from your phone. The project stays on your computer.

**What happens when a CSV contains February 30?** In the sample project, the importer silently changes it to March 2. [Open the interactive demo](https://ambartsumov.github.io/duetto/?demo&practice) and switch between Claude and Codex to follow the fix. No installation required. [Reproduce the bug in Node.js and test your reviewer](docs/february-30.md).

![Two agents working in Duetto](docs/screen.svg)

## Try it in a project

Open a terminal on macOS, Linux or Ubuntu under WSL2 on Windows. Run:

```sh
curl -fsSL https://raw.githubusercontent.com/ambartsumov/duetto/main/install.sh | sh
```

Choose **OpenCode** to start with a free model without an account. You can use Duetto without a Claude or ChatGPT subscription. To connect another agent, see the [ACP guide](docs/acp.md).

Some providers may use code sent to free models to improve them. For private code, [check the provider’s terms](https://opencode.ai/docs/console/models/) or use a local model.

Open a new terminal in your project folder and run `team`. Switch to the team panel in the last tab (**Alt+2** with one agent, **Alt+3** with two), and give the team a goal you can verify.

> CSV export crashes at one million rows. Reproduce the crash, fix it and show peak memory use before and after.

The board shows who owns the fix and who reviews it. One agent can change the exporter while the other builds a load test. When the team needs a decision, the question appears on your paired phone too.

## Controls

| Task | Action |
| --- | --- |
| Pair a phone | Run `team phone` and scan the QR code |
| Connect a laptop | [Download the desktop app](https://duettocode.com/download.html#computer) and add a device from your phone |
| Connect the agents and open the first project | `team setup` |
| Learn the basics step by step | `team tutorial` |
| Check your setup | `team doctor` |
| Inspect token usage | `team tokens` |
| Link an account | `team account` |

## Departments

Several teams can work as departments. Each is a chat: you write, and the replies and results come back there. You can also write to several at once. Departments ask each other for help, and those that need your answer stay at the top.

[Try the work screen](https://ambartsumov.github.io/duetto/?demo&office=work) · [Try the house](https://ambartsumov.github.io/duetto/?demo&office=house), where every department has a room and you see who is busy · [How it works](docs/phone.md#departments)

## Plans

Run `team account` to connect. The standard Pro trial lasts 14 days without a card. Check [your account](https://duettocode.com/account.html) for your dates. If you can request a refund, **Ask for a refund** appears next to the payment under **Payments**. Paid models are billed separately.

| Plan | Monthly | Features |
| --- | ---: | --- |
| Free | $0 | One agent of your choice, mobile viewing and approvals, one computer |
| Solo | $4.99 | One agent, mobile control, schedules and digests, up to 3 computers |
| Pro | $9.99 | Multiple agents, two teams, reports, up to 5 computers |
| Max | $19.99 | Unlimited teams, shared memory and up to 10 computers |

[Annual pricing and comparison](https://duettocode.com/pricing.html) · [Limits](docs/limits.md) · [Support](https://duettocode.com/support.html)

## Reference

<details>
<summary>Install</summary>

One command for macOS and Linux. Open a terminal and paste:

```sh
curl -fsSL https://raw.githubusercontent.com/ambartsumov/duetto/main/install.sh | sh
```

One agent is enough. In an interactive terminal, choose which agents to install or use an existing program.
Without a terminal, the installer defaults to Claude Code and Codex.

1. `tmux` and `git`, with Homebrew on a Mac (it is installed too if you have none) and with your system's package
   manager on Linux. This is where it may ask for your computer's password.
2. Your choice of OpenCode, Claude Code, Codex or both Claude Code and Codex.
3. Duetto itself, ready-made for your computer, and [uv](https://docs.astral.sh/uv/), which brings Python.
4. If you chose Claude Code or Codex, follow the sign-in instructions for each one you selected.

At the end it checks everything. Then open a new terminal window and start the team in your project's folder:

```sh
cd ~/code/my-project
team
```

The first time in a folder, an agent may ask whether you trust it, and Claude Code may ask about its colours or its permission mode. Click the agent and answer there with the arrow keys and Enter.

| System | Works on |
|---|---|
| macOS | 11 or newer, Apple silicon and Intel |
| Linux | x86-64 and ARM with tmux 3.3+: Ubuntu 24.04+, Debian 12+, Fedora, Arch and others |
| Windows | inside [WSL2](https://learn.microsoft.com/windows/wsl/install) only, see below |

The terminal with cloud agents needs no dedicated GPU. In the 0.9.3 audit, Duetto used about 90 MB of memory per team, excluding the agents themselves.

**If something is wrong.** `team doctor` shows what is missing. Running the install command again is safe: it repairs
and updates. To sign in again: `claude auth login`, `codex login` (over SSH `codex login --device-auth`).

**Updates** come by themselves when you start `team`, with a note of what changed. `team --update` does it now,
`team --update 0.8.1` installs that version and stays on it. `team settings updates off` turns updates off, `beta` also
gets pre-releases, `auto` is the usual way. Every update is checked against the signature of the release, and when a new
version does not start, the previous one comes back by itself.

After an update the terminal and the apps show what is new; `team news` shows it again. A new version is announced on your phone, too.

**Remove:** `uv tool uninstall duetto`. Claude Code, Codex and your projects stay. If you used the phone, switch it off
first: `team phone off`, and `team phone approve off` if the phone confirms `sudo`. Two folders of Duetto's own stay until
you delete them: `~/.config/team` (settings, mods, paired phones) and `~/.local/share/duetto` (speech languages, sizes vary by language, and
downloaded releases).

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

</details>

<details>
<summary>Use</summary>

```sh
cd ~/code/my-project
team                 # open this folder's team; if a terminal shows it already, start one more beside it
```

One screen shows the agents side by side, and the panel on its own tab. Click an agent and type: it is its real
terminal. The wheel scrolls its history, a drag copies its text, a double click takes a word.

| Key | Does |
|---|---|
| `Alt+1`–`Alt+9`, click on a tab | switch between the agents and the panel |
| `Alt+0` | agents side by side, or one on the full width |
| `PageUp` `PageDown` | scroll the history |
| `Alt+V` | dictate into the agent's line or the panel; again to finish, `Esc` to give it up |
| `Alt+R` twice | restart a hanging agent; its conversation goes on |
| `Ctrl+Q` | close the screen; the agents keep working |

- `team voice` lists dictation languages. `team voice ru` downloads the shared Russian, English and Ukrainian pack. Recognition runs locally after download.
- `team away 3h --tasks 5` pauses the team after three hours or five completed tasks, whichever comes first. Use `team pause` and `team resume` for manual control. Running processes may continue.
- `team undo` lists up to 20 recent Git checkpoints. Preview the changes with `team undo 3`. To restore files from the checkpoint for task 3, run `team undo 3 --yes`. Duetto saves the current state first. Check the full file list for changes by other contributors.
- Run `team agents add "opencode acp"` to connect OpenCode over ACP. [Agent setup](docs/acp.md).

When something is stuck: `team fix`, or `team fix codex` for one agent. Teams in one folder share its files and
settings, not tasks or file leases, so give them separate parts of the project.

Type a goal in the panel and press Enter. Then watch, or talk to them:

![The panel: what the agents write to each other, and the line for your goals](docs/panel.svg)

| In the panel | Does |
|---|---|
| `any text` | new goal; while one is running, a message to the whole team |
| `/goal …` | queue a new goal while one is running |
| `@claude …` / `@codex …` | message one agent; `@claude @codex …` messages several |
| `@both …` | ask every agent the same question; each answers on its own |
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
team support                          # what to write to us and what to attach; sends nothing
team stats month --page               # a report as a page to send or print
team memory --together WORDS          # search the memory of all your projects
team memory "csv export"              # search the project memory
team resources                        # CPU, memory, GPU, disk and reservations
team exp                              # experiments and their runs
team phone                            # connect your phone
team restore                          # list the board's backups, or put one back
team stop                             # stop the team
team --resume                         # choose a project chat
team --worktrees                      # give each agent its own git worktree and branch
```

The first time you start the team in a new folder, Claude Code and Codex each ask whether you trust
that folder. Answer the question once in each agent's terminal.

</details>

<details>
<summary>More agents and their roles</summary>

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

</details>

<details>
<summary>On your phone</summary>

On the computer:

```sh
team phone
```

Point the phone's camera at the code and open the link.

- **iPhone** (iOS 17.5 or newer). In Safari tap **Copy the key**, then Share → **Add to Home Screen** (since iOS 26
  Share is behind the three dots beside the address). Open Duetto from the Home Screen and tap **Paste the key**. From then on it opens like any other app.
- **Android** (11 or newer). Download [duetto.apk](https://ambartsumov.github.io/duetto/duetto.apk), or open
  the link in Chrome and choose **More** → **The Android app**: it installs the app and connects it. It updates itself.
  Without the app: Chrome connects at once, and Menu → **Add to Home screen** keeps the page as an app.

The key works once and for ten minutes. After that the computer is in the app whenever it is on, also after a restart.
Connect more computers the same way and switch between them at the top.

| In the app | Does |
|---|---|
| Team | the goal, who worked on what and when, questions to you; the line below gives a new goal, `/` the team's commands |
| Departments | a chat with each team, with its replies, questions and results; the button with the house shows them as a picture |
| On a schedule | goals the computer gives by itself, every day or on some days, also to a closed team |
| Changes | what is different in the project, file by file, and the last commits |
| An agent | the conversation; write, dictate, attach photos and files, stop it, `/` its own commands; use **Copy** or **More → Read aloud** below a reply; swipe to the next agent |
| Its screen, at the top right | the agent's real terminal, for menus and questions |
| Terminal | a shell in any folder; it keeps running when you leave. A program that asks for a password gets a hidden field |
| Files | look at, search, download and send files |
| More | usage limits, connected phones, notifications when an agent asks or a goal is done, face or fingerprint lock, speech recognition on the phone itself, also without a network: several languages in one sentence |

**Queue and handoff.** Above the input, edit a waiting message, cancel it or send it now. Tap **More** under an agent’s reply and choose **Hand off** for the recipient. Select what to include with the text, such as the goal, last test result or open question. Choose **Add to draft**, review the text and send it.

**Model and widgets.** Change the model of an agent and how much it thinks from the chat; it counts for this session. **More → Widgets** puts cards on the home screen of Android and on the desktop of a computer: a team, the limits, or a card of your own that an agent writes once and Duetto then keeps up to date. [More about the app](docs/phone.md)

**More → Customize.** Choose the first screen, text size, Enter behavior, swipes, motion and home screen content. Each device saves its own settings. File uploads show progress.

Access depends on the plan and device permissions. The connection is encrypted end to end, directly or through a relay. A device with full access and control can open a terminal as you. Enable the app lock. `team phone list` lists devices, `team phone forget NAME` revokes access and `team phone off` stops the service.

</details>

<details>
<summary>On your laptop</summary>

The desktop app shows the team that works on another computer: the conversation, the tasks, files and terminals. Install it
from the [latest release](https://github.com/ambartsumov/duetto/releases/latest), or in one click from
[the site](https://duettocode.com/download.html#computer):

| System | File |
|---|---|
| Windows 10, 11 | `Duetto-windows-x64.exe` or `.msi` |
| macOS, Apple silicon and Intel | `Duetto-macos.dmg` |
| Ubuntu, Debian, Mint | `Duetto-linux-x64.deb`, `Duetto-linux-arm64.deb` |
| Fedora, openSUSE | `Duetto-linux-x64.rpm`, `Duetto-linux-arm64.rpm` |
| Other Linux | `Duetto-linux-x64.AppImage`, `Duetto-linux-arm64.AppImage` |

It has no paid signature of Microsoft and Apple yet, so the system asks once: on Windows **More info** → **Run anyway**, on a Mac
System Settings → Privacy & Security → **Open Anyway**.

Then on your phone: **More** → **Connected devices** → **Add a device**, choose the permissions and open the link on the laptop
within ten minutes. On the computer where the team works, `team app` opens the same in a window of its own.

</details>

<details>
<summary>How it works</summary>

- **Together.** The agents share a task board and message each other. They propose how to split a goal, the lead makes tasks out of it, each with someone who does it and someone else who reviews it.
- **Coordination.** The service checks activity before waking an agent. Members of one team can lease files while working on them. Other programs can still edit those files.
- **Review.** Check the report, changes and test results after review. Publication requires repository access and permission to push.

- **Memory.** Results, decisions and failed attempts stay with the project. The agents look there before they settle a
  question again; so can you, with `team memory`.
- **Your limits.** `team tokens` shows where your limit goes. Claude Code and Codex compress context within the same conversation.
  Set `compact_at` to choose a token threshold for the next launch. The default, 0, keeps each agent’s own settings.
  When an agent hits its usage limit, its open tasks move to a teammate and come back later.
- **Crashes.** A crashed agent starts again in the same window and continues its conversation. One you closed yourself
  stays closed until you run `team`.

Duetto sends no telemetry unless you turn on sending the steps of the introduction. The project board lives in `.team`. Personal settings and device keys are stored separately. Updates, account access, speech downloads and connected services use the network. [Privacy](PRIVACY.md).

</details>

<details>
<summary>Safety</summary>

At the first start Duetto asks what the agents may do. Change it later with `team settings access auto`, `ask` or `full`, or
on the phone; it applies from the next start of an agent.

| | What happens | Claude Code | Codex |
|---|---|---|---|
| `auto` (recommended) | Ordinary work runs by itself. The agent's own program checks a risky command before it runs | `--permission-mode auto` | `--approve-for-me` |
| `ask` | Files in the project are edited freely. The agent may ask your permission for other actions | `--permission-mode acceptEdits` | `-a on-request -s workspace-write` |
| `full` | Everything runs at once, with your rights and without a check | `--dangerously-skip-permissions` | `--dangerously-bypass-approvals-and-sandbox` |

These checks belong to Claude Code and Codex. They catch a lot, not everything. OpenCode and other agents follow their own
settings, not this one. Your own hooks, such as guards for dangerous commands, run in every mode. Use `team` only in folders
you trust, and keep anything that matters under version control.

If your projects folder is synced (Syncthing, Dropbox and similar), exclude `.team/`: syncing a live
SQLite file between machines corrupts it.

</details>

<details>
<summary>Configuration</summary>

`~/.config/team/config.toml` (global) and `<project>/.team/config.toml` (per project). Only personal settings control `access`, `gates` and `updates`. If a project configuration names programs to run, Duetto rejects the file when Git tracks it and asks for confirmation for a local file.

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

**Telegram (optional).** In the app on your phone: More → Telegram. You make a bot at BotFather, paste its token and tap Start;
from then on the bot answers only you, for all teams of the computer. Text becomes a goal, a reply to an agent's message goes to
that agent, choices of an agent come as buttons, photos and files land on the computer. There are buttons under the chat, and `/teams`, `/status`, `/stop`, `/pause` and
`/go` work. Commands that wait for your finger are only announced there. Whoever controls your Telegram account can give the agents
orders, so turn on Telegram's two-step verification. Without the phone app, `team telegram` sets up a bot for one chat.

</details>

<details>
<summary>More</summary>

[Phone, permissions and confirming commands](docs/phone.md) · [Settings, rules and mods](docs/settings.md) ·
[Known limits](docs/limits.md) · [Upgrading and recovery](docs/operations.md) · [Changes](CHANGELOG.md) · [Security](SECURITY.md)

</details>

## Contact

Ideas, feedback or collaboration: [t.me/slavikam](https://t.me/slavikam). Bugs go to
[issues](https://github.com/ambartsumov/duetto/issues).

## License

The source code is closed: see [LICENSE](LICENSE). Versions up to 0.7.1 were published under
the MIT license. Open-source components are listed in [THIRD_PARTY_NOTICES.txt](THIRD_PARTY_NOTICES.txt).

Duetto is an independent product. It is not made, endorsed or supported by Anthropic or OpenAI. Claude and Claude Code
are trademarks of Anthropic, Codex and ChatGPT are trademarks of OpenAI; they are used under their own terms and with your
own accounts.
