# Duetto on the phone

[Русская версия](phone.ru.md)

Run `team phone` on your computer, scan the QR code and open the link.
On iPhone, copy the key in Safari, add Duetto to the Home Screen, open it from there and paste the key.
See “On your phone” in the [reference](../README.md#reference) for details.

## Working with a team

- The **What changed** summary on the home screen covers activity since your last visit. To turn off the morning report about yesterday’s work, run `team settings digest false` on the computer.
- Tap an agent’s name or swipe sideways across the chat, even over a table. The chat shows what the agent is doing and for how long. For Claude Code and Codex, you can also see context and usage meters when the computer has that data.
- Check the message status to see whether it reached the agent. Above the input field, you can edit a queued message, cancel it or send it now.
- To continue with another agent, tap **More → Hand off** on a message, choose what to include and review the text before sending.
- When you send a file to the computer, you can track the upload. If a folder fails to open, check the reason on screen and try again.
- The button with the name of the model, under the message, changes the model of the agent and how much it thinks. It is for this session only. If the program asks something first, for example about paid credits, its question comes to you.

Under **More → Customize**, choose the start screen, text sizes and what appears on the home screen. You can also disable swiping and reduce motion. These preferences apply to this device only.

## Departments

Tap the **Departments** button at the top of the team screen. Tap the plus to add a department
and select a team on this computer.

Each department is a chat. The list shows its last words, what it is doing and how many messages
you have not read. Departments that need your answer come first. On a wide screen, the list
stays on the left and the conversation on the right.

Open a department and write. A working team reads the message right away, and a free team
takes it as its next goal. If the team is stopped, the message waits until it starts.
You can cancel a message nobody has read yet. Replies, questions and results appear in the same
conversation. The line at the top shows the current work and opens the team.

To write to several departments at once, tap the pencil above the list. The message appears in
the conversation with each of them.

The button with three dots opens the name, colour and charter of a department. The charter holds
up to 1,000 characters of standing instructions. Write it yourself or ask the lead agent for a draft.
Until you approve the draft, new goals include the current charter.

### House

Tap the house button at the top to open a separate full-screen view. Tap a room to zoom in,
then tap an agent’s screen to open the conversation. The house loads only when you open it.
With reduced motion enabled, the picture stays still.

## Who can do what

The key from `team phone` grants full device access. Available actions also depend on your plan.
Treat the key like a password. It works once and expires in ten minutes.

To let somebody else in, open **More → Connected devices → Add a device** and choose what they may do:

| Access | Allows |
|---|---|
| Full access | teams, the terminal, files and settings |
| Teams only | writing to the agents, setting goals, sending files, viewing project files of running teams |
| Only look | the chat and the changes, without sending |

**Teams only** is for people you trust: agents run commands on your computer for whoever writes to them, and what they may touch
is decided by [`access`](settings.md#what-agents-may-do), not by the phone.

The same page changes the access of a connected phone or disconnects it.

| Command on the computer | Does |
|---|---|
| `team phone` | shows the key as a picture and as text |
| `team phone list` | the connected phones |
| `team phone forget NAME` | takes one phone out |
| `team phone off` | takes no more calls from any phone |

If you lose the phone, run `team phone forget NAME`. When Duetto is opened in the browser or from the Home Screen, **Unlock with
face or fingerprint** keeps others out while the phone is in their hands. The Android app has no such lock and relies on the lock
of the phone.

## Updating Duetto on the computer

With full access, open **More → Versions and updates** to check both the app and the computer.
Teams keep working during the download, pause briefly for installation and resume the same conversations.
If the new version fails to start, the computer restores the previous one. Run `team news` to read the release notes again.

## Widgets on Android

**More** → **Widgets** shows the cards as they look on the home screen; a tap puts one there. There is the team that matters most now,
every team, the limits of the agents, and cards of your own. The look is solid, glass or clear, chosen above the cards for all of them. Hold a widget to change its size
or to choose another card. A card that waits for your answer is coral as a whole.

The computer sends a card only when its content changes, at most once a minute, a question at once. The time in the corner says when.
Between two pictures nothing of the widget runs on the phone. What stands on the home screen can be read by whoever holds the phone.

For a card of your own write what it should show. Claude Code or Codex on your computer writes a small program for it, outside every team and with the access
you chose for your agents; this one run counts towards your limits. Then Duetto runs the program itself, about once a minute, only while the card is on a screen.
It lies in `~/.config/team/widgets/`. Up to 12 such cards.

## Cards on the desktop of a computer

In the app for the computer **More** → **Widgets** puts the same cards on the desktop, under the other windows. Drag a card to where it should stand;
a click opens its team, and the cross that appears under the pointer takes it off. The app draws a card only when its content has changed, so it has to be running: the tray is enough.
Wayland lets no program choose the place of its window. With the first card the app starts anew once and runs through XWayland until the last card is gone.

## Android permissions

The app from `duetto.apk` asks only when you switch a function on. Without a permission the rest keeps working.

| Permission | What for |
|---|---|
| Internet, network state | the connection to your computer |
| Notifications | questions of agents, finished goals, commands that wait for you, the progress of a download |
| Microphone, audio settings | dictation, only while you dictate |
| Fingerprint or face | signing a confirmation |
| Over other apps, full screen | the confirmation appears at once, whatever app is open |
| Messages from Google's push service | a second way: a question or a message wakes the app when it is closed |
| Running in the background, start with the phone, no battery limits | **Connection in the background**: questions come at once. It uses more battery |
| Installing apps | the app updates itself |

If the switch for **Over other apps** is grey, open Android's page about the Duetto app, tap the three dots and choose
**Allow restricted settings**. This option varies by device.

## Dictation

**More → Speech recognition** downloads a language: about 33 MB, once. English, Russian and Ukrainian come together, so one
sentence may mix them. From then on this device recognises speech by itself, also without a network, and the sound stays on it.
The same page downloads a language to your computer, for the terminal, for voice messages in Telegram and for phones that have none.

If the phone has no model ready, Duetto may send audio to the connected computer if it has a model installed.
If neither model is available, the phone or browser may use its own speech service and send audio to that provider.

In a browser on a computer and in the desktop app `Alt+V` starts dictation and ends it. The words appear in the message field
where the cursor stands, also between words already there. You read them and send. In the terminal it is `Alt+V` too, `Esc` gives it up. `team voice` lists the languages, `team voice ru`
downloads one. To hear you the terminal needs one of `parec`, `arecord`, `pw-record` or `ffmpeg` on Linux, `sox` or `ffmpeg` on a Mac.

The recognition is [TinyASR](https://github.com/dkaraush/tinyasr) with the models of Telegram.

## Confirming commands

`sudo` and dangerous commands of Claude Code and Codex can wait until you confirm them on the phone with a finger or a face.

The computer needs Linux with `python3` and `openssl`. On macOS this does not work yet.

1. On a device with full access, open **More → Confirming commands** and tap **Switch on**. The app shows a command with a code.
2. Run it on the computer, or tap **Open the terminal** and run it there:

   ```sh
   team phone approve CODE
   ```

   It asks for the administrator's password, because it changes how `sudo` works.
3. Codex asks once whether it may trust the new hook. Agree.

You choose in the app what to ask about:

| Kind | Examples |
|---|---|
| Administrator commands | `sudo` |
| Deleting folders and disks | `rm -rf`, `mkfs`, `docker prune` |
| What git cannot undo | `push --force`, `reset --hard` |
| Stopping services, turning off | `systemctl stop`, `reboot` |
| Downloaded scripts | `curl … \| sh` |
| Installing programs | `npm`, `pip`, `uv`, `cargo` |
| Passwords and access | `.env`, `gh auth`, keys of ssh |

A command waits for up to nine minutes. After a no it does not run. Without an answer an agent's command does not run either, and
`sudo` asks for the password as usual. `sudo` asks every time: it no longer remembers the password for some minutes.

While you sit at the computer yourself, `sudo` asks for the password there and does not call the phone. Duetto can tell this only
on the GNOME desktop: the screen is unlocked and the mouse or keyboard was used in the last five minutes. On other desktops it
asks the phone.

The phone signs the exact text it shows you. The computer checks the signature with a key that only the administrator can
change (`/etc/duetto`), so another program on the computer cannot say yes for you.

This stops mistakes. It does not stop a program that hides a dangerous command on purpose: the kinds are recognised by the
text of the command.

After an update of Duetto, `team phone approve` without a code brings the system copy to the new version. The phones stay.

`team phone approve off` removes all of this from the system.

## When something does not work

| What you see | What to do |
|---|---|
| The phone does not find the computer | The computer must be on and awake. Run `team phone` there: it starts the connection if it was off |
| A new phone does not connect | The key may be used or older than ten minutes. Run `team phone` again for a new one |
| No notifications in the Android app | In **More** switch on **Notifications**, then tap **Check notifications**. Also switch on **Connection in the background** and **No battery limits** |
| No notifications in the browser | In **More** switch on **Notifications**, then tap **Check notifications** |
| No notifications on an iPhone | They work only when Duetto was opened from the Home Screen, not in a Safari tab |
| A question about a command does not come | Look in the app itself: an open question is shown there too, even when notifications are off |

What leaves your devices and what does not is in [PRIVACY](../PRIVACY.md).
