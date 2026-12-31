# Duetto on the phone

[Русская версия](phone.ru.md)

How to connect a phone is in the [README](../README.md#on-your-phone). This page explains what the app may do, why Android
asks for each permission, and how to confirm dangerous commands with a finger or a face.

## Who can do what

A phone connected with the key from `team phone` can do everything you can do at the computer: talk to the agents, open a
terminal, read and send files. Treat the key like a password. It works once and for ten minutes.

To let somebody else in, open **More → Connected devices → Add a device** and choose what they may do:

| Access | Allows |
|---|---|
| Full access | teams, the terminal, files and settings |
| Teams only | writing to the agents, setting goals, using their terminals, sending files, seeing the files of the project |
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

**More → Duetto update** shows what is new and installs it. The download goes on while the teams work. Then the teams stop for
about a minute and go on with the same conversations. You can close the app meanwhile. When the new version does not start, the
computer puts the previous one back and the app shows the reason. Only a phone that may do everything has this page.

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
**Allow restricted settings**. Android does this to every app that was not installed from a store.

## Dictation

**More → Speech recognition** downloads a language: about 33 MB, once. English, Russian and Ukrainian come together, so one
sentence may mix them. From then on this device recognises speech by itself, also without a network, and the sound stays on it.
The same page downloads a language to your computer, for the terminal, for voice messages in Telegram and for phones that have none.

Until a language is there the phone's own recognition does it, one language at a time. Depending on the phone, the sound may go to
the maker of its keyboard or browser.

In a browser on a computer and in the desktop app `Alt+V` starts dictation and ends it. The words appear in the message field
where the cursor stands, also between words already there. You read them and send. In the terminal it is `Alt+V` too, `Esc` gives it up. `team voice` lists the languages, `team voice ru`
downloads one. To hear you the terminal needs one of `parec`, `arecord`, `pw-record` or `ffmpeg` on Linux, `sox` or `ffmpeg` on a Mac.

The recognition is [TinyASR](https://github.com/dkaraush/tinyasr) with the models of Telegram.

## Confirming commands

`sudo` and dangerous commands of Claude Code and Codex can wait until you confirm them on the phone with a finger or a face.

The computer needs Linux with `python3` and `openssl`. On macOS this does not work yet.

1. In the app open **More → Confirming commands** and tap **Switch on**. The app shows a command with a code.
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
