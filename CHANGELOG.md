# Changelog

## 0.9.8 (2027-01-02)

- You can answer an agent's question by voice and attach files. An answer you have begun is kept.
- If your plan becomes smaller while more teams are open, the extra ones wait and are not closed. To go on in another team, resume it.
- `@both` also works from the phone and from Telegram. Each agent's answer shows at once, without waiting for the others.
- The QR code of `team phone` can be read in a dark terminal too.
- Android: the pairing link opens the installed app, and the key that works once is not spent in the browser.
- A Telegram bot that is not connected yet explains how to connect it. Once connected, it has buttons under the chat: what is going on,
  another team, stop an agent, pause and go on.
- If another program closes the Duetto screen, the terminal stays usable, and Duetto says that the agents go on and how to come back.
- Getting to know Duetto. At the first start the app shows on a demo project how to give a goal, answer an agent and keep the work going
  when a limit runs out. You can close it, go on from the same place, and see it again in More → Getting started.
- In the terminal `team setup` checks the computer, connects the agents and opens the first project, and `team tutorial` explains the basics
  step by step.
- The phone no longer loses the computer after a broken direct connection. Before, it could be told “Access closed” although nobody had
  removed it.
- Duetto does not start on a `.team` board that came with somebody else's git repository: its goals would reach your agents in your name.
- Device rights are stricter: a phone that may only view cannot change anything or open files outside the project.
- A sign-in code from our email now has 8 digits. Load the sign-in page again if it asks for 6.
- The free trial is given once for a person and once for a computer.
- The phone keeps what you were doing. After a break you read on from the same place, an answer the computer refused is back in its field,
  an attached file waits for its message, and a file you take away stops being sent.
- A pairing link from somebody else no longer switches the app to their computer: it asks first.
- The desktop app saves files to Downloads, opens links from agents in your browser, pastes what another program copied on Linux, and can
  be quit under More.
- The website asks before it tells Meta about a visit. Without your yes nothing is loaded from Meta and nothing is sent to it.
- Confirming with your finger is stricter: `rm -r -f`, `git push -f` and other common forms are asked about too, the phone shows the whole `sudo`
  command with its options and variables, and if the check itself fails, the command does not run.
- A message from the phone arrives in the order you wrote it, is not lost when the agent has crashed, and is not glued to unfinished text
  in the agent's terminal. What you say to an agent no longer waits up to 20 seconds behind the messages of others.
- In Telegram each agent you asked answers, and after a refusal no old answer comes as a new one.
- The Telegram bot hears you while it downloads a file and does not lose what you sent before Duetto started. What you write during a goal
  goes to all agents as more about it, and `/goal` with a text sets the next one. Several photos with one caption arrive as one goal. If the
  bot's token is revoked or another program reads the bot, the app says so.
- A check that prints without end and a forgotten file of hundreds of megabytes no longer fill the memory.

## 0.9.7 (2027-01-01)

- Each department is now a chat. Open it and write: a team at work reads your message at once, a free team takes it as its next goal.
  Replies, questions with answers to tap and results come back to the same conversation. The list shows the last words and what you
  have not read, and departments that need your answer come first. The pencil writes to several at once.
- The **Departments** button stands at the top of the team screen.
- Duetto no longer types `/clear` into agents. Their conversations are compressed by the agents themselves. If you want that to happen
  earlier, set `compact_at`; it applies from the next start of the agent.

## 0.9.6 (2027-01-01)

- Your own card no longer needs a team. Under **More** → **Widgets** say what it should show: Claude Code or Codex on your computer writes a small
  program for it once, and from then on Duetto runs that program itself, so the card costs nothing of your limits.
  If it does not work out, the card says why, and you can remove it.
- Cards are checked before you see them: the figure instead of a word such as "Normal", nothing twice, no emoji.
- A card can draw up to four rows as rings that show what is left. A ring that is nearly empty turns coral.
- The program of a card runs only while the card stands on a screen or the list is open. It has ten seconds and 16 KB for its answer.

## 0.9.5 (2027-01-01)

- In Departments, assign work to one team, several or all of them and get the results in chat.
  Questions waiting for you appear at the top of the list. Write a department charter or approve an agent’s draft.
  The house button opens a separate full-screen view that loads only when you open it.
- A question of an agent comes up over any screen of the app, with answers to tap and room for your own. While you write it stays one
  line, and you can put it away for later. In Telegram the answers are buttons.
- Android: widgets for the home screen. A team and how far it is, the limits of the agents, or a card of your own: say what it should show,
  and an agent makes it and keeps it up to date. Solid, glass or clear: choose the look for all cards, or for one in its own menu. A question that waits for you colours the whole card. The phone draws a card only when
  its content changes, nothing runs in between.
- Computer: the same cards on the desktop. Click a card under **More** → **Widgets**, drag it anywhere; it stays there after a restart.
  In Linux under Wayland the app starts anew once and then runs through XWayland while there are cards.
- A command such as `/usage` stays in the chat, with what the program answered under it. Compacting shows while it goes on and says how much
  of the conversation is left. A choice such as `/model` comes up as buttons.
- The model of an agent and how much it thinks are changed from the chat: Claude, Codex and agents over ACP that offer a choice. It works
  while Claude answers, and only for this session: your default for new ones stays.
- The screen of an agent scrolls: with a finger, the wheel or the two buttons, also without a connection. Programs that take the whole
  screen get the wheel and the taps. A line you send is there at once, reaches the computer once and in order, also over a break.
- While an agent thinks, the app has something better to say than "Thinking".
- Dictation: what you have said is written down to the end, also when you tap the check mark early or leave the screen.
- A sign-in to your account belongs to the computer it was made on. Copied to another one it gives nothing there, and a sign-in that two
  computers use is ended. `team account` connects a computer again and says why it was needed.
- The larger the plan, the more computers it connects: Free one, Solo three, Pro five, Max ten. Phones are not counted.
- The same computer connected again does not take a second place in the account.
- When an agent hits its limit, the reviews that waited for it go to another free agent. Removing the next-to-last agent of a team no longer fails.

## 0.9.4 (2026-12-31)

- Connect the agent you already use. **Add an agent** in the app shows a list with search: OpenCode, Claude Code, Codex and the agents of
  the ACP registry. Choose one, agree to its installation, done. In the terminal it is `team agents add` with the name of the agent, or
  with the command of your own program.
- A Claude or ChatGPT subscription is not required. The installer asks which agent to install; OpenCode has free models that need no account.
  Some free models may use what you send to improve themselves, so check their terms before you give them private code.
- Any agent can lead a team, also alone: a team with only OpenCode takes a goal, does it and closes it.
- An agent over ACP that needs an account shows how to sign in and goes on afterwards. Its pane also shows what it is doing.
- A file an agent names shortly opens from the phone also when it lies outside the team's folder: it is the one
  the agent worked with before it wrote to you.
- The program that checks your plan has to be the one from the same release. If it is missing or changed, Duetto says so and how to repair it.

## 0.9.3 (2026-12-31)

- The light theme is white. Buttons, text sizes and corners follow one scale in the app, on the site and in Android.
- While something loads, its shape is on the screen. When it does not come, the app says why and offers to try again.
- Sending files to the computer shows the progress. Empty folders and a search without results say so.
- Android: the first start without a connected computer no longer ends in an error on the page.
- A check that takes too long is ended together with its group of processes. Before, they went on in the background.
- When a team's window is gone, its service ends too and is not started again every minute.
- The service of a team no longer collects open files and memory when it runs for days.
- A full disk is reported as a full disk. What was saved before stays; the unfinished write is undone.
- Security updates of the packages Duetto is built from.

## 0.9.2 (2026-12-30)

- Dictation runs on the phone or computer itself, also without a network. Download the languages you need, about 33 MB each; some
  can be mixed in one sentence. In the terminal and the desktop app `Alt+V` starts it, `team voice` downloads languages for the terminal.
- Duetto tells you about a new version with a notification, and after an update shows what is new: in the terminal, on the computer
  and on the phone. `team news` shows it again.
- Screens of the apps open at the tap, not after the computer has answered. Folders you have opened before are there without waiting.
- Messages that wait for an agent stand above the message field. Edit them, cancel them or send them now. None shows up twice any more.
- Hand work over from one agent to the other: choose what goes along, read the text, then send it.
- `team away 3h --tasks 5` limits work without you by time and number of tasks. `team pause` and `team resume` pause the team and start it again.
- `team undo` lists the tasks you can go back from, `team undo 3 --yes` puts files back as they were before task 3. What is there now is saved first.
- Any agent that speaks ACP can join a team: `team agents add "opencode acp"`. More in docs/acp.md.
- The apps have a section that is yours to set: the first screen, the size of text, swiping between agents, what Enter does, less
  motion, and what the home screen shows. Every device keeps its own.
- The home screen says what has changed since you last looked.
- The dark theme is truly black now, and lists and settings are grouped with the same spacing everywhere.
- Swiping between agents also works over tables. On a computer the arrow keys switch them.
- An answer from the phone cannot land on another question any more. Several choices can be ticked one after another.
- How full a conversation is counts up to the point where the agent compacts it.
- A warning that memory runs low comes once from a computer, not from each of its teams.
- `?demo&practice` on the app's page is a small task to try without installing anything.
- The free trial of Pro is 14 days for new accounts. Accounts made before 2027 keep their 30.
- Ask for a refund next to the payment in your account.

## 0.9.1 (2026-12-28)

- The apps show what an agent says while it works, not only its answers, and what it is doing right now with the seconds running.
- Every agent has its own meters: how full its context is, and how much of the 5-hour and weekly limits is used. Duetto reads them on
  your computer, from what Claude Code and Codex write there. It asks their servers nothing. Claude's appear after its first answer.
- A message says what became of it: sending, delivered, in the queue, read.
- Plans: Free is one agent, Solo adds work from the phone, Pro is several agents, Max has the most. Connect an account and Pro is open
  for 30 days without a card. What you buy or cancel is known in the terminal and in the apps within seconds.
- Without a network a paid plan works for up to 14 days. When a plan ends, your projects, tasks and memory stay.
- A connection dropped on the way to the account server is tried again.
- What you send to a terminal in the first moment after it opens is no longer lost.

## 0.9.0 (2026-12-28)

- Duetto for the computer is an app of its own now: Linux (.deb, .rpm and AppImage, Intel/AMD and ARM), Windows and macOS. From a laptop
  you see the team that works on your main computer, answer it and open its terminals. Everything goes over the same encrypted
  connection as from the phone.
- The app has one page, Versions and updates: it shows the version of the app and of the computer and checks both at once.
- `team app` opens Duetto in a window of its own on the computer where the team works.
- An account, if you want one: the browser opens, press Connect, nothing to type. `team` offers it once, `team account` does it later.
  Everything works without an account as before, and nothing is sold yet.
- `team stats` shows what the team has done in a week, a month or all the time: tasks, tests, and what the review sent back.
  `team stats month --page` makes a page to send or print.
- In the morning your phone says what was done yesterday. `team settings digest false` turns it off.
- `team memory --together WORDS` searches the memory of all projects of this computer.
- `team support` says where to ask and writes a file with checks to attach. It holds no code and no conversations.
- The terminal shows how much of the goal is done and names an agent that waits for your answer, with the key that opens it. On a
  narrow terminal the hints below are no longer cut in the middle.
- The apps have a new look with more room. More is sorted into groups, a question says which agent asks it, and the account is
  connected with one button there.
- Android: the Back button and the gesture go one screen back instead of closing the app.
- After an update of Duetto an open terminal in the app looked alive, but what you typed was lost. Now it closes and says so.
- A pairing link that was used or is too old says so, instead of blaming your connection.

## 0.8.12 (2026-12-27)

- Phone app: "Send now" no longer stops the work of Claude. The message is read at once, and a command that was running goes on in the
  background.
- Long messages arrive. A long text goes as a .md or .txt file: tap it to read it formatted, or to edit it before you send it.
- Text in the conversation can be selected right where it is. "Read aloud" and "Quote" are under the three dots.

## 0.8.11 (2026-12-27)

- Phone app: what you send stands in the conversation at once, like in any chat, and the answer comes under it. The strip with sent
  messages above the text field is gone.
- Text of several lines sent to Claude, for example something pasted, was missing from the conversation and stayed below as
  "Delivered". Now it is in its place, in older conversations too.

## 0.8.10 (2026-12-26)

- The phone app is quicker where there is no direct connection. The list of teams was sent whole every second; now only what changed
  is sent. In our test the traffic fell from 44 to 5 KB/s, and a message arrived in about 0.6 seconds instead of 2.
- Opening the app no longer hangs for 4 seconds when the phone and the computer began on different relays.
- If no relay answers at once, the app tries again without waiting 12 seconds. A connection that got stuck starts anew when you
  come back to the app.
- A message is no longer held up while a team is starting.
- Errors of the computer are shown in plain words, not as "os error 13".
- Codex goes back to work when its limit was reset early. Before, the team waited until the old time.

## 0.8.9 (2026-12-25)

- Updates and the installer get through a bad network. A download that breaks is taken up again where it stopped; before, one broken
  connection was enough for "could not download". If an older version keeps saying that, run the installer once more.
- An agent removed while the team works no longer comes back to the list as "offline".

## 0.8.8 (2026-12-25)

- The app no longer says that it is connected while its connection is dead. This happened when it went to the background just as
  it was connecting: messages, answers and buttons then did nothing until the app was closed.
- Android: questions and messages come two ways, over the app's own connection in the background and sealed through Google's push
  service. The second one is there to wake the app after you have swiped it away. "More" shows when it last worked.
- Android: "More" has "Update the app" when a newer one is out, and says why an update did not work.
- An answer given over a connection that has just broken is sent again after 3 seconds, not 8.
- On a phone without Google services Android starts the app again by itself after the phone has stopped it. "Confirming commands" shows when the app was last stopped and why.
- Much lighter while nothing runs. The helper that every agent keeps takes 23 MB of memory instead of 81 and has no libraries of
  others. The phone service reads the teams once for all phones and only where something changed, and reads far less from the disk.
  An idle team writes its sign of life to the disk every 30 seconds instead of every 5.
- The descriptions of the team's tools are a third shorter: agents spend fewer tokens on them.
- The log of the phone service says which phone came and went.

## 0.8.7 (2026-12-25)

- The phone no longer gets the same request to approve a command again and again. When the connection broke while the answer was
  on its way, the answer was lost and a request already decided came back.
- The Android app offers to stay connected in the background, so that a question about a command comes while the app is closed too.
  The switch used to be off, and nothing said so.
- One limit of Claude Code or Codex gives one notification, and it says until when to wait.
- Stopping a team yourself no longer sends a notification about trouble.
- A connection lost during the update check no longer stops `team`.

## 0.8.6 (2026-12-24)

- The phone app no longer says "The computer is offline" on every button while the chats still show. The computer filled the relay
  with old pictures of the teams, and answers waited behind them until the app gave up. Now it sends only the newest one.
- A tap is answered at once, also while the app is still connecting. With an old Duetto on the computer the app says to update it.
- Ready-made roles are shown in your language.

## 0.8.5 (2026-12-24)

- Files from the computer come to the phone much faster when the two connect directly, and the app now keeps trying to connect
  directly. Before, one failed attempt left it on the slow relay.
- A broken connection no longer spoils a download: it goes on from the same place. If the file changed meanwhile, it starts anew.
- In the Android app downloads go on after you leave it. The notification shows how much is done and has a Stop button.
- In the app a strip shows what is being downloaded and how long is left, and you can use the rest of the app meanwhile.

## 0.8.4 (2026-12-24)

- `sudo` and dangerous commands confirmed on the phone no longer fall back to the password when a notification to a browser gets
  through before your answer. To get the fix into the system copy, run `team phone approve` once after the update.
- With `plan_approval = "user"` the agents really wait for your yes: before, they could take their tasks at once. The lead tells
  you the plan, and nobody starts a task until `Ctrl+A` or `/approve`.

## 0.8.3 (2026-12-24)

- Duetto on the computer is updated from the phone: More, "Duetto update". Everything is downloaded while the teams work, then
  they stop for about a minute and go on with the same conversations. The computer finishes by itself if the phone goes away.
- Your computer can recognise your speech: in the app under More, "Speech recognition on the computer". You can mix languages
  in one sentence, and the sound goes only to your computer. The model is downloaded once.
- A project's own `.team/config.toml` that names programs to run no longer starts them silently. `team` shows the programs and
  asks once, and asks again when they change. A file that came with a git repository still cannot name programs at all.
- A mistake in a settings file is explained in plain words. A team that is running keeps its last good settings, and you can
  still open it.
- With confirmation on the phone `sudo` asks every time: it no longer remembers the last answer for some minutes.
- An agent that asks something while it starts (trust this folder, update, sign in) is shown as "waiting for your answer" on the
  screen, on the phone, in Telegram and in `team status`. An agent that is still starting is no longer shown as closed, and one
  that ended while starting is no longer shown as starting.
- Installs on Macs with an Intel processor again: a library that comes with Duetto no longer has builds for them.
- A key pressed at the very moment the screen opens is no longer lost.
- New guides: [the phone](docs/phone.md), [settings, rules and mods](docs/settings.md), [known limits](docs/limits.md).

## 0.8.1 (2026-12-23)

- Agents no longer run every command without a check. The first start asks once: ordinary work by itself and risky commands
  checked (recommended), commands wait for you, or everything at once as before. **If you update from 0.8.0 and want the old
  way, choose 3 or run `team settings access full`.** OpenCode and other agents follow their own settings.
- Your teams on the phone, from anywhere: `team phone` shows a code, the phone's camera opens the app. Chats with every agent,
  goals and commands, a terminal in any folder of the computer (passwords, Ctrl+C and the rest of the keys), files both ways,
  several computers, notifications when an agent asks or a goal is done. iPhone and Android, no app store, no server to rent. See the README.
- Goals on a schedule: the computer gives a team its goal every day or on some days, also when the team is closed.
- What has changed in a project is on the phone, file by file. Answers can be read aloud.
- `sudo` and dangerous commands of agents can wait for your finger or face on the phone (Linux). You choose which ones.
- One Telegram bot for all teams, connected in the app: goals, answers to agents, their choices as buttons, photos and files.
- An agent stopped with Esc is free at once. With a status line that shows the time it stayed "busy" and was never woken.
- The installer tries again when the connection breaks off while it fetches Claude Code or Codex.
- `team tokens` shows where the usage limit of Claude Code goes and at what length compacting a conversation pays off,
  calculated from your own sessions. `team tokens set` turns that on for all of Claude Code, `team tokens undo` takes it back.
- An agent whose conversation has become long no longer compacts it between two tasks. It writes a note with your rules, its
  decisions and what comes next, and goes on in a new conversation with it. This works for Codex too. Inside a task Claude
  compacts only at 250,000 tokens.
- Settings and mods: `team settings` changes how all teams or one of them work, `team mods` adds your own buttons, rules and
  commands that run on an event. Both are on the phone too.
- Updates are signed: `team` installs only what carries the signature of the release. When a new version does not start, the
  previous one comes back by itself. `team --update 0.8.1` installs that version and stays on it, `team settings updates`
  is `auto`, `beta` or `off`.
- An agent whose teammates are all closed can finish its task with evidence; the task then says that nobody reviewed it.
- Messages an agent did not read before it was removed go to the lead instead of getting lost.
- [PRIVACY.md](PRIVACY.md) lists every connection Duetto makes. It sends no telemetry.

## 0.8.0 (2026-12-23)

- `team agents` shows who is on the team; `team agents add codex tester` adds an agent, `role` gives another role in your
  own words or a ready-made one, `remove` takes it off. It works while the team is running, also from the panel with
  `/add`, `/role` and `/remove`. An agent that leaves passes its tasks and reviews on.
- OpenCode can join with the models you set up in it, not only with a local model.
- Agents stand side by side when each has at least 60 columns.
- An agent you had closed yourself could start again on Ubuntu 24.04 (tmux 3.4). It stays closed now.
- Duetto is closed source from this version on and free to use. The programs are compiled; the license changed from MIT, which
  stays in force for versions up to 0.7.1.

## 0.7.1 (2026-12-22)

- One command installs everything on macOS and Linux: tmux, git, Claude Code, Codex and Duetto, then signs you in to
  both agents and checks the result. See the README.
- Ready-made builds for macOS (Apple silicon, Intel) and Linux (x86-64, ARM): the new screen no longer needs Rust, and
  updates take these builds too.

## 0.7.0 (2026-12-22)

- A new screen, written in Rust: the agents side by side at full height. A click picks an agent, the wheel scrolls
  its history, a drag copies its text only. Alt+1, Alt+2, Alt+3 switch, Alt+0 shows one agent on the full width.
- Agents are woken again: on the shared screen of 0.6.1 and 0.6.2 the daemon always took the user for typing.
- A second terminal in the same folder starts an independent team. `team --team N ...` works with a certain one.
- `team fix` gets a stuck team going, `team fix codex` or Alt+R twice restarts one agent in its conversation.
- `team --update` installs the newest version now. `team --resume` lists the chats of all teams of the folder.
- An idle agent with an unfinished task goes on with it. Tasks handed over while an agent was away come back.
- The project memory keeps the result of every finished task and the reasons of rejections by itself.
- Fewer requests and shorter conversations: messages come with any tool answer, `claim` returns the whole task, and
  Claude compacts a conversation above 120,000 tokens between two tasks (`compact_at`, 0 turns it off).

## 0.6.2 (2026-12-17)

- The agents now stand one above the other, full width, over the panel, so the terminal selects text by
  itself and a selection takes no line of another agent. Alt+Up and Alt+Down move between them.
- Local agent: a file an earlier run of the quality gates made (such as `.coverage`) no longer stops the
  next review.

## 0.6.1 (2026-12-17)

- One screen again: `team` shows Claude and Codex above the panel, which keeps the board and the chat for
  goals in the lower 30%. `team claude` and `team codex` still open an agent alone in a terminal of its own.
- macOS: process checks for experiments and GPU reservations work without `/proc`.

## 0.6.0 (2026-12-17)

- The panel opens tasks, agents, messages, resources, experiments, changes, memory and history beside the
  conversation: `F2` to `F10`, or `/` for every command. The layout is remembered.
- Messages survive a crash: what an agent took but did not confirm comes again after its restart.
- Tasks have subtasks, enforced dependencies, acceptance points and evidence. Three rejections block a task.
- Crashed agents and teamd start again by themselves. A turn cut off by an error goes on.
- Shared project memory, experiment records and GPU reservations: `team memory`, `team exp`, `team resources`.
- `team diag` finds what is wrong, `team restore` puts back a backup of the board.
- `team telegram` keeps the bot's token in the system's secret store.
- A `.team/config.toml` that came with a repository can no longer name programs to run.
- Your board is upgraded on first start, after a backup in `.team/backups`.

## 0.5.5 (2026-12-17)

- Local agent: a quality gate that rewrites the files it checks sends the task back instead of letting
  unchecked code through; new files a gate makes, such as `.coverage`, are left out.
- Approval also notices a changed executable bit or symlink target.
- The diff check works before the first commit, and a git error now stops the review instead of passing
  as an empty diff.
- With `--worktrees`, the gates and the checks run in the local agent's own worktree.

## 0.5.4 (2026-12-17)

- A long multi-line text pasted into the panel is kept whole: it shows as `[pasted text #1, N lines]`
  and goes to the team in full. Before, only its first line was kept.

## 0.5.3 (2026-12-17)

- Local agent: approval also notices a file first created or changed after the quality gates passed.

## 0.5.2 (2026-12-17)

- Local agent: approval also notices later edits in a leased folder, in files with spaces or non-Latin
  names, and in files the agent changed through the shell without a lease.

## 0.5.1 (2026-12-17)

- Local agent: a task escalated to a cloud agent is reviewed by the other cloud agent, not by the local
  one, and waits in review while that agent is limited.
- Tasks are no longer given to a local agent that is still waiting for its model server or is down; a
  todo task it already has moves to a cloud agent after two minutes.
- A local agent's task reaches review only through `request_review`, and its approval holds only while
  the files are as they were when the quality gates passed.
- The diff check now sees new files, so a `noqa` or skipped test in a new file is flagged too.

## 0.5.0 (2026-12-17)

- Each agent has a terminal of its own: `team` opens the panel, `team claude` and `team codex` open
  the agents. They work like plain terminals: drag to select, double- and triple-click, scroll back
  with the wheel, `Ctrl+Shift+C`. Claude and Codex run inline and no longer capture the mouse.
- Duetto runs its own tmux server, so your other tmux sessions keep their settings. A team started
  with an older version keeps its old layout until `team stop`.
- Gone with the shared screen: `Ctrl+F`, `Alt+1`/`Alt+2` and `/zoom`.

## 0.4.3 (2026-12-17)

- Selecting text no longer stops after a few characters or jumps around. Every redraw of the panel
  made tmux reset the mouse mode, and VS Code's terminal clears its selection each time.

## 0.4.2 (2026-12-17)

- Back to the usual mouse: a drag goes to Claude and Codex again. To select text the terminal's way,
  hold `Shift` while dragging (`Option` on macOS); add `Alt` to stay within one pane. F1 lists this.

## 0.4.1 (2026-12-17)

- Text in the Claude and Codex panes can be selected with the mouse: drag, or double-click a word,
  triple-click a line. It is copied when you let go. Scrolling and clicks work as before.

## 0.4.0 (2026-12-17)

- After an update `team` describes every version you skipped, not only the last one.
- A running team's panel says when a new version is out.
- `TEAM_CHANNEL=beta` gets pre-releases too.
- Installs from PyPI (`uv tool install duetto`) update themselves as well.

Panel

- Text typed while a goal is running goes to the whole team instead of queueing as a new goal;
  `/goal text` queues one. Telegram works the same way.
- Russian typed with the English layout on (`ghjljk;fq`) is read as Russian (`продолжай`).
- `@claude @codex text` messages several agents; a bare `@claude` says what is missing.
- A question from an agent is marked "claude is waiting for your answer" until you reply.
- A limited agent shows when its limit ends: "codex limited until 5:31 PM".
- A message to several agents takes one line in the feed.
- Feed text can be selected with the mouse and is copied when you let go.
  tmux now passes copies made in the agents' panes on to your terminal's clipboard.

Fixes

- A task handed to its reviewer gets the previous owner as reviewer, so nobody reviews their own work.
- The panel no longer crashes when its timer fires while it closes.

## 0.3.0 (2026-12-16)

- `team` updates itself when a new release is out and says what changed, in your language.
  Set `TEAM_NO_UPDATE=1` to turn this off.

## 0.2.0 (2026-12-16)

Panel

- New layout: each agent's state and current task on the top line; the goal with its phase
  (plan › build › ship › done), elapsed time and a progress bar; tasks ordered by what needs
  attention, with status marks and owner → reviewer.
- Feed with times and a colour per agent; the daemon's routine nudges take one grey line.
- `F1` or `/help` lists every key and command; `/pause`, `/approve`, `/cancel`, `/zoom`; `↑`/`↓`
  bring back earlier inputs. The panel is two lines taller.

Command line

- `team status --json` for scripts; `team log [-f]` follows the team's messages and events.
- `team doctor` marks each check ✓ or ✗ and says how to fix a failure.

Fixes

- Cancelling a goal frees its file leases.
- A task with a reviewer cannot be marked done by its owner, and nobody approves their own task.
- `finish_goal` refuses while tasks are still open.
- A limited agent's tasks move once a teammate is back, instead of never.
- Messages to `all` reach only the agents in the current config.

## 0.1.0 (2026-12-16)

First release.

- `team` starts Claude Code and Codex side by side in tmux with a control panel underneath.
- Shared SQLite board with goals, plan proposals, tasks, reviews, messages and file leases, exposed to
  the agents as MCP tools.
- `teamd` wakes idle agents when something is waiting for them, hands off work when an agent hits its
  usage limit or exits, and lets a teammate stand in as lead.
- Ship protocol: full tests, one commit, push, `gh run watch`, fix loop, report in `.team/reports/`.
- `team --resume`, `team --worktrees`, `team say/status/report/stop/doctor`.
- Optional Telegram bot and notification command.
- Generic third agent (any terminal CLI, such as a local model).
- Usage limits shown only on screen (Codex) are detected and trigger the same handoff.
- Interface in English and Russian (`lang`, `TEAM_LANG` or the system locale).
