# Privacy

[Русский](PRIVACY.ru.md)

Duetto works without an account, and neither the program nor the app sends telemetry. Your code, conversations and
files never go to the author. If you create an account, the server of Duetto keeps what is listed under "The account".

## What stays on your computer

- The board, tasks, memory and messages of a team: the `.team` folder of the project.
- Settings, and the keys and list of connected phones: `~/.config/team`.
- The conversations of Claude Code and Codex: where these programs keep them themselves.

## What goes out

| When | Where to | What it sees |
| --- | --- | --- |
| Always | The makers of the agents you use (Anthropic, OpenAI and others) | What the agents read and write for you, under your account and their terms. Duetto sends them nothing beside that. |
| You connected the computer to an account | The server of Duetto at Cloudflare (`api.duettocode.com`) | When you connect: the computer's name and a checksum (SHA-256) of the system's own number of this computer; the number itself is not sent. Then about every 15 minutes while Duetto runs, and when a limit is checked, to renew the permission of your plan: the checksum, the last permission, a random number of this installation and that Duetto is in use. By the checksum the server sees that a sign-in was not copied to another computer; it is deleted with the computer in your account. |
| Installation and updates | GitHub, PyPI, Astral | Your network address and what is downloaded. Checking for updates is turned off with `team settings updates off`. |
| You opened the phone app | GitHub Pages, where the app is kept | The network address of the phone. |
| You connected a phone | Public iroh relays (`*.relay.n0.iroh.link`), address servers of Google, Cloudflare and Nextcloud | Network addresses, the time and amount of traffic. The content is encrypted between the phone and the computer. |
| You turned on notifications in the browser, or use the Android app | The push service of your browser (Google, Apple or Mozilla), for the app Google | That a notification came, and when. The text is encrypted. |
| You connected a Telegram bot | Telegram | The messages, files and voice that go through the bot. They are not encrypted end to end. |
| You opened a local site from the computer on the phone | Hugging Face, where an empty page for it is kept | The network address of the phone. The site itself goes through the encrypted connection. |
| You dictate before you have downloaded a language | The speech recognition of your phone or browser | What you say while the microphone is on, under the terms of its maker. |
| You download a language for speech recognition | Hugging Face, once for each language | The network address of the phone or computer that downloads it. From then on that device recognises the speech. A phone without a language of its own sends the sound to your computer. It is not kept. |

## The account

An account is optional. If you create one, the server of Duetto at Cloudflare keeps your email, name, GitHub login and
number, the names and checksums of connected computers, the browsers you are signed in with, and dates. You can download or delete
this data in the account. `team account out` disconnects a computer.

## The website

The page https://duettocode.com/ counts visits with PostHog (USA): the country, the browser and system,
where the visitor came from and which buttons are pressed. It uses no cookies, leaves nothing in the browser, and PostHog
does not store network addresses. If you leave your email there for the discount, it is kept in PostHog and used only for
that message. To have it deleted, write to the link below.

## Payments

Payments are taken by [Pocketsflow, Inc.](https://www.pocketsflow.com/privacy) (United States), the legal seller of the subscription. The card number goes
to its page and never to us. We keep the plan, the amount, the currency, the date and the number of the payment. Your email may be seen by both.

## The Android app

It asks for a permission when you use what needs it: the microphone for dictation, notifications, showing a request over other
apps, installing its own updates. Fingerprints and faces stay in the phone: the app only learns that the check passed.

## Deleting

`team phone off` ends the connection of all phones. On the phone, remove the app or clear its data. On the computer, delete the
`.team` folder of a project and `~/.config/team`, and remove the program with `uv tool uninstall duetto`. Messages in Telegram
are deleted in Telegram.

Questions: https://t.me/slavikam
