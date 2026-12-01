# Contributing to Mantiza

Thanks for helping. Mantiza is young, so almost any help counts.

## Ways to help

| | |
|---|---|
| 🐛 **Report bugs** | A task that went wrong, with the steps, is very useful. Use the [bug form](https://github.com/samratjagtap/Mantiza/issues/new/choose) |
| 📱 **Test on other iPhones** | Mantiza has mostly been tested on one iPhone 14 Plus. Reports from other models and iOS versions help most |
| 📝 **Improve the docs** | If a setup step confused you, it will confuse the next person |
| 🧠 **Fix and build** | Issues labelled [`good first issue`](https://github.com/samratjagtap/Mantiza/labels/good%20first%20issue) are a good start |
| 💡 **Ideas** | Post them in [Discussions → Ideas](https://github.com/samratjagtap/Mantiza/discussions/categories/ideas) first |

## Before you start

- **Read the license.** Mantiza is under the [Functional Source License](LICENSE.md): anyone can
  use and change it, except to build a competing commercial product, and each version becomes
  Apache-2.0 after two years. Your contributions are published under it.
- **Sign the CLA.** On your first pull request a bot asks you to agree to the
  [Contributor License Agreement](CLA.md), by posting one comment. You keep the copyright in your
  work; the CLA lets the project use it, including under future licenses. Pull requests can't be
  merged without it.
- **For anything bigger than a small fix, open an issue first** and say what you plan to do. It saves
  you work if the change doesn't fit, or someone is already on it.

## Set up

Follow [Getting started](docs/getting-started.md) until Mantiza runs a task on your iPhone. You
need a real iPhone and a StickS3: the simulator has no screen sharing and no Bluetooth mouse.

## Project rules

These keep Mantiza safe and shippable. Pull requests that break them can't be merged.

1. **Public iOS only.** Users will only install the app, its widget and the StickS3, with Developer
   Mode off. No private APIs, no jailbreak tricks, nothing that needs a computer at run time, and
   nothing the App Store wouldn't allow.
2. **The cheapest reliable route first.** Siri for Siri's jobs, then iOS directly (links,
   frameworks, keys), and the AI screen route only for the rest.
3. **Fix the cause where it lives.** When a task fails, find the kind of failure and fix it in the
   shared code, so every task and app benefits. Don't special-case one prompt, one app or one
   screen.
4. **Safety is not optional.** Don't weaken the approvals, the blocked apps or the payment rules
   (Mantiza never sees a payment screen, never types a PIN, code or password, and never approves a
   payment) without discussing it in an issue first.
5. **Privacy.** Screenshots go only to the AI services the user configured. No analytics, no
   tracking, no new servers.
6. **Your own code.** Don't copy code from other projects, even small pieces. If you think Mantiza
   needs a library, open an issue first: every dependency has to fit the license and the App
   Store.
7. **No secrets in the repository.** Keys live in `~/.mantiza/keys.env`. `Secrets.swift` is generated
   and git-ignored. Never commit it, and never paste keys or unchecked screenshots into issues.

## Code style

- **Swift:** follow the code around you. Swift 5 language mode, Apple frameworks only, `@MainActor`
  for UI and agent state.
- **Comments say why**, in plain English, and name the evidence: the iPhone screen or test run that
  showed the problem. Write for someone new to the code.
- **Firmware:** keep the serial and Bluetooth command names in step with
  [`DeviceLink.swift`](apps/mantiza/Sources/Mantiza/DeviceLink.swift).
- **Docs:** short sentences, plain words, steps people can follow.

## Making a change

1. Fork the repository and make a branch: `git checkout -b fix/short-name`.
2. Make your change.
3. Check it:
   - **App:** `cd apps/mantiza && python3 scripts/make_secrets.py && xtool dev build` must succeed.
     Then install it and run the tasks your change affects on a real iPhone.
   - **Firmware:** `cd firmware/mantiza-device && pio run` must succeed. Flash it and pair again
     if the Bluetooth report map changed.
   - **Scripts:** `python3 -m py_compile <file>`.
4. Commit with a short message that says what changed and why: `Pointer: wait for the sheet before
   tapping Share`.
5. Push and open a pull request. Fill in the template, especially **how you tested** (iPhone model,
   iOS version, the tasks you ran and what happened).

## What happens to your pull request

- **Checks** run automatically: the firmware build and the scripts. They must pass.
- **The CLA bot** asks you to sign, the first time.
- **The maintainer reviews it.** For changes to the agent, a reviewer may ask for a run report or a
  screen recording of the task.
- Changes are merged into `main` with "Squash and merge".

## Security problems

Don't open an issue. Report them privately as described in [SECURITY.md](SECURITY.md).

## Code of Conduct

Everyone taking part follows the [Code of Conduct](CODE_OF_CONDUCT.md).
