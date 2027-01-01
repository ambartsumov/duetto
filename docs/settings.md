# Settings, rules and mods

[Русская версия](settings.ru.md)

Settings, rules, agents and mods can be changed under **More** in the phone or desktop app or with the commands below. The
app offers a few ready values for each setting and the agent programs it finds on the computer; any other value or program is set
by a command.

Under **More → Customize**, choose the start screen, text sizes for chat, terminal and code, and whether to show the summary and history on the home screen.
You can also adjust swiping, reduce motion and choose whether to include the goal and question in handoffs.
If you turn off sending with Enter on desktop, use Ctrl+Enter or ⌘+Enter. Each device keeps its own preferences.

## Settings

```sh
team settings                                # what is set now
team settings plan_approval user             # for this folder
team settings plan_approval user --global    # for every folder without its own value
team settings plan_approval default          # drop the value of this folder
team settings all default                    # drop all of them
```

After `default` the folder follows the value for every folder, and the original one if there is none; add `--global` to drop that
one too. `--global` with a value also drops this folder's own, so that the new one holds here.

| Setting | Values | At first | What it does |
|---|---|---|---|
| `access` | `auto`, `ask`, `full` | `auto` | what agents may do without asking, see below |
| `lang` | `system`, `en`, `ru` | `system` | language of Duetto and of the agents' answers |
| `plan_approval` | `auto`, `user` | `auto` | `user`: a plan waits for your yes |
| `auto_balance` | `on`, `off` | `on` | waiting tasks go to an agent that is free |
| `compact_at` | tokens from `50000`, `0` for never | `120000` | Claude Code and Codex: between two tasks of a goal, a conversation longer than this starts afresh from a short note |
| `limited_handoff_s` | seconds | `120` | when an agent hits its limit, its tasks go to others after this time |
| `worktrees` | `on`, `off` | `off` | every agent works in its own copy of the project (git worktree), from the next start |
| `restart_max` | number | `5` | how many times in a row a crashed agent is started again |
| `stuck_after_s` | seconds | `1800` | when an agent shows nothing new and uses no processor for this long, you are told |
| `digest` | `true`, `false` | `true` | morning summary of yesterday’s work on Solo, Pro and Max |
| `updates` | `auto`, `beta`, `off` | `auto` | new versions of Duetto by themselves, trial versions too, or never |

Use `team settings digest false` to turn off the morning summary.

`access` and `updates` are yours alone and always hold for every folder, so `all default` resets them for every folder too. A
project cannot set them from its own `.team/config.toml`.

The files are `~/.config/team/config.toml` for everything and `<project>/.team/config.toml` for one folder. In the app,
**More → Team settings** can also copy the settings and the rules for all teams as text, to paste them on another computer.
`access`, `updates`, the list of agents and rules of single folders are not in that text.

## What agents may do

| `access` | Claude Code | Codex |
|---|---|---|
| `auto` | works, its own check stops risky steps | works, its own check approves or stops |
| `ask` | edits files, asks before commands | works inside the project, asks for the rest |
| `full` | never asks | never asks, no sandbox |

A new value works from the next start of an agent. OpenCode and other agents follow their own settings, not this one.

To confirm single dangerous commands with a finger instead, see [Confirming commands](phone.md#confirming-commands).

## Rules

Rules are plain text that every agent reads when it starts:

```sh
team settings rules "Answer briefly. Never change files in legacy/."
team settings rules "Commit messages in English." --global
```

## Agents

One agent can lead the team on its own. Run `team agents add` to choose a program. To connect an installed [ACP agent](acp.md), pass its launch command in quotes.

```sh
team agents                            # who is in the team
team agents add "opencode acp"
team agents add codex reviewer         # one more, with a role
team agents add "aider --model X" "cheap bulk edits" --name helper
team agents role codex "tests only"
team agents lead codex                 # who gets your goals and divides the work
team agents remove helper
```

The program of an agent must already be installed. Add `--global` to change the team of every folder that has no list of its own;
in a folder that has one the command refuses it. The lead can be changed only while the team is stopped.

[Connect over ACP](acp.md) · [Agent limits by plan](limits.md)

### Programs named by a project

A project's `.team/config.toml` can name programs to run: agents, `notify_cmd`, the settings of OpenCode. Duetto shows them and starts
them only after you agree in a terminal, and asks again when they change. From the phone such a team does not start until then. A
file that is kept in git cannot name programs at all.

Duetto compares the names and command lines, not what is inside the scripts and files they point to. Look at those yourself when
the project is not yours.

## Mods

A mod is a small text file that adds buttons, rules for agents or commands that run by themselves when something happens.
It never changes Duetto itself.

```sh
team mods                              # yours, and the ready-made ones
team mods add FILE                     # or a link: https://…, a GitHub page or a gist
team mods look FILE                    # what a file or a link would do, without adding it
team mods run NAME 1                   # press its first button
team mods off NAME                     # also: on, remove
```

In the app: **More → Mods**. There you can paste a link or the text, or describe in words what you want and the team writes
the mod. Such a mod appears switched off, so that you can look at it first.

A whole mod:

```toml
name = "Before a release"
about = "Checks the project and tells me when it is done"

rules = "Before saying that something is done, run the tests."

[[button]]
title = "Check security"
say = "Check this project for security problems and list them, the worst first."

[[button]]
title = "Count lines"
run = "git ls-files | xargs wc -l | tail -1"

[[when]]
event = "done"
run = 'notify-send Duetto "$DUETTO_TEXT"'
```

| Key | What it is |
|---|---|
| `name` | the only one that is required |
| `about` | one line for people |
| `rules` | text that agents read |
| `[[button]]` | `title` and either `say` (a goal for the team) or `run` (a command in the project folder) |
| `[[when]]` | `event` and `run` |

| `event` | When |
|---|---|
| `start` | the team has begun a goal |
| `done` | a goal is done |
| `talk` | an agent asks you something or tells you something |
| `trouble` | something went wrong: an agent crashed, is silent or has hit its limit |

A command of `[[when]]` gets the variables `DUETTO_EVENT`, `DUETTO_TEXT` and `DUETTO_TEAM`. It may run for ten minutes. If it
fails, Duetto tells you.

Commands of a mod run as you, with all your rights. That is why:

- before adding, Duetto shows everything the mod does and asks;
- a file with any key Duetto does not know is refused, so nothing in it goes unnoticed;
- links must be `https`, a file is at most 64 KB, and a mod never updates itself from its link;
- a project cannot bring mods with it, they live only in `~/.config/team/mods`.
