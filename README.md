<img src="app/icon.png" width="96" alt="">

# Telegram (for astraOS)

A client for Telegram on [astraOS](https://github.com/tnuproject/astraos), written in Lyra and drawn by
the system itself, with **Bubble Motion**, its springs.

> **Not affiliated with Telegram.** This is an unofficial app that uses the Telegram API. Telegram FZ-LLC
> neither made, approves nor supports it. "Telegram" and its logo are trademarks of Telegram FZ-LLC; they
> are used here only to say which service the app connects to.

## What it is made with

- **[TDLib](https://github.com/tdlib/td)** by Aliaksei Levin and Arseny Smirnov, the library that Telegram
  offers for apps like this one (Boost Software License 1.0), at commit
  [`61f2c63`](https://github.com/tdlib/td/commit/61f2c63ee8aa0020f00d1d937b3eefb47a466767). It does all the
  speaking with Telegram, its encryption and what is kept on this computer.
- `engine/main.cpp`, a hundred lines around TDLib that carry its JSON over a pipe.
- `app/`, the app itself, in Lyra. Its windows began as those of
  [WhatsApp (for astraOS)](https://github.com/tnuproject/whatsapp-for-astraos)
  (GPL-3.0).

## What it does

Chats, groups and channels with folders and the archive; text with its looks, photos, films, voice messages,
files, stickers, polls, places and contacts; replies, reactions, forwarding, pinned messages, edits; search in
a chat and everywhere on Telegram; Saved Messages; invitations; privacy, sessions and storage. The way in is a
code for the phone, or a number with its code and password. Calls, secret chats and stories are only in
Telegram's own apps.

## The API key

Telegram asks every app for a key of its own, made once by whoever publishes the app at
<https://my.telegram.org/apps>; it serves everybody who installs that package, and they just sign in with the
code or their number. It is not in this repository. Put it in `app/api.json` before packing:

    {"id": 12345, "hash": "0123456789abcdef0123456789abcdef"}

A package without it asks for the two values at the first start.

## On phones

On a phone with astraOS it is the same app with the same engine, laid out for a phone: one page after the other, a bar of
glass below, large titles, back by the edge. Only `app/phone/src/frame.lyra` is different there; it stands in the place of
`app/src/frame.lyra`. One signs in with the number and the code, or with a code for the camera of another phone. While the app
is closed it goes on listening for messages, if one does not switch that off in its settings; after a restart of the phone it
has to be opened once.

## Building

GitHub Actions build the engine for x86_64 and 64-bit ARM, and for phones (`phone-aarch64`, `phone-x86_64`: they go
into `app/phone/bin/android-aarch64` and `app/phone/bin/android-x86_64`) (`.github/workflows/engine.yml`). With what they
made unpacked in `build/engine-x86_64` and `build/engine-aarch64`,

    bash pack.sh OUT.apkg KEY

makes the package. `TELEGRAM_DEMO=1` starts the app with invented people and without any connection.

## Licence

GNU GPL, version 3 or later. TDLib is under the Boost Software License 1.0. The icon belongs to Telegram
FZ-LLC and is not covered by either.
