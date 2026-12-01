<p align="center">
  <img src="images/o6-lockup.png" alt="Mantiza" width="560">
</p>

<p align="center">
  <b>An AI assistant that does things on your iPhone, the way you would.</b><br>
  Ask it by voice or text. It uses Siri, iOS and, when it has to, the screen itself.
</p>

<p align="center">
  <a href="LICENSE.md"><img alt="License: FSL-1.1-ALv2" src="https://img.shields.io/badge/license-FSL--1.1--ALv2-blue"></a>
  <a href="https://github.com/samratjagtap/Mantiza/actions/workflows/ci.yml"><img alt="CI" src="https://github.com/samratjagtap/Mantiza/actions/workflows/ci.yml/badge.svg"></a>
  <img alt="iOS 27+" src="https://img.shields.io/badge/iOS-27%2B-black">
</p>

---

"Book a cab home." "Reply to Priya on WhatsApp that I'm 10 minutes late." "Order milk on Blinkit."
Siri can't do most of that, because iOS doesn't let one app tap inside another. Mantiza gets around
this with public iOS features only:

- **An iPhone app** plans the task and watches the screen.
- **A small Bluetooth device** (an M5Stack StickS3) is the iPhone's mouse and keyboard, through
  AssistiveTouch, and does the tapping and typing.
- **Two AI models** decide each step, with your own API keys.

No jailbreak, no private APIs, no Mac required.

> [!IMPORTANT]
> **Mantiza is early.** It isn't on the App Store yet. To use it today you build it yourself, flash
> a StickS3, and turn on Developer Mode on your iPhone. Expect rough edges, and watch it while it
> works.

## What it can do

| | |
|---|---|
| **Siri's jobs, through Siri** | Alarms, timers, settings, weather, music, notes: the device opens Siri and types the request |
| **Straight through iOS** | Calls, WhatsApp and SMS, email, directions, calendar, reminders, flashlight, brightness |
| **Anything on screen** | Opens the app, reads the screen, taps, types, scrolls and swipes until the job is done |
| **Learns** | A task that worked is replayed next time without the AI: faster and free |
| **Asks first** | Before paying, ordering, deleting or posting. Banking and password apps are off-limits |
| **Payments stay yours** | It fills the cart, then hands over at the pay button: you pay with your own PIN or Face ID |
| **Ways in** | Chat, voice, widget, Live Activity with Stop, schedules ("every morning at 8…") |

How it all works, including privacy: [docs/how-it-works.md](docs/how-it-works.md).

## Get started

| Step | Guide |
|---|---|
| 1. What you need, flashing the StickS3, API keys | [Getting started](docs/getting-started.md) |
| 2. Build and install the app | [On Windows](docs/build-windows.md) · [On a Mac](docs/build-mac.md) |
| 3. iPhone settings (5 minutes) | [iPhone settings](docs/iphone-setup.md) |

You need an iPhone on iOS 27 or later, an [M5Stack StickS3](https://docs.m5stack.com/en/core/sticks3),
a Windows PC or an Apple-silicon Mac, an Apple Account, and API keys for Google Gemini plus OpenAI or
OpenRouter.

## Repository

| Folder | What's in it |
|---|---|
| [`apps/mantiza`](apps/mantiza/) | The iPhone app, its widget and Live Activity (Swift, built with [xtool](https://github.com/xtool-org/xtool)) |
| [`firmware/mantiza-device`](firmware/mantiza-device/) | The StickS3 firmware (C++, PlatformIO) |
| [`tools/xtool-bridge`](tools/xtool-bridge/) | Lets WSL on Windows reach the iPhone over USB |
| [`tools/debug-inbox`](tools/debug-inbox/) | Receives task reports from development builds on your computer |
| [`docs`](docs/) | Setup guides and how Mantiza works |
| [`images`](images/) | The Mantiza logos (see [TRADEMARKS.md](TRADEMARKS.md)) |

## Contributing

Bug reports, testing on other iPhones, docs and code are all welcome. Start with
[CONTRIBUTING.md](CONTRIBUTING.md). Contributors sign a short [CLA](CLA.md) on their first pull
request, and everyone follows the [Code of Conduct](CODE_OF_CONDUCT.md).

Questions go to [Discussions](https://github.com/samratjagtap/Mantiza/discussions). Security
problems are reported **privately**, as [SECURITY.md](SECURITY.md) explains.

## License

Mantiza is **source-available** under the [Functional Source License, Version 1.1, ALv2 Future
License](LICENSE.md) (FSL-1.1-ALv2), part of [Fair Source](https://fair.io/):

- **You can** use, study, change and share Mantiza for any purpose except a competing commercial
  product or service: personal use, your company's internal use, education, research.
- **You can't** sell or offer a product or service built from it that competes with Mantiza.
- **Two years after each version is published**, that version also becomes available under the
  [Apache License 2.0](https://www.apache.org/licenses/LICENSE-2.0).

The license text is what counts; this is a summary. "Mantiza" and its logos are trademarks: forks
must use their own name ([TRADEMARKS.md](TRADEMARKS.md)). Third-party components:
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

Mantiza is not affiliated with Apple, Google, OpenAI or M5Stack.
