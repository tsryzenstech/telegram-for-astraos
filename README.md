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
- `app/`, the app itself, in Lyra.

## The API key

Telegram asks every app for a key of its own, made with the account of whoever publishes the app at
<https://my.telegram.org/apps>. It is not in this repository. Put it in `app/api.json` before packing:

    {"id": 12345, "hash": "0123456789abcdef0123456789abcdef"}

A package without it asks for the two values at the first start.

## Building

GitHub Actions build the engine for x86_64 and 64-bit ARM (`.github/workflows/engine.yml`). With the
programs in `app/bin/linux-x86_64` and `app/bin/linux-aarch64`,

    bash pack.sh OUT.apkg KEY

makes the package. `TELEGRAM_DEMO=1` starts the app with invented people and without any connection.

## Licence

GNU GPL, version 3 or later. TDLib is under the Boost Software License 1.0. The icon belongs to Telegram
FZ-LLC and is not covered by either.
