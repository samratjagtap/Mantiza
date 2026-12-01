# Instructions for AI coding agents

Read this before changing anything in this repository. People using Claude Code, Codex, Copilot or
similar tools: your agent should follow it too. Humans: see [CONTRIBUTING.md](CONTRIBUTING.md).

## What this is

Mantiza is an iPhone assistant. The app (`apps/mantiza`, Swift, built with xtool) plans tasks and
watches the screen through ScreenCaptureKit. An M5Stack StickS3 (`firmware/mantiza-device`, C++,
PlatformIO) acts as the iPhone's Bluetooth mouse and keyboard through AssistiveTouch. Overview:
[docs/how-it-works.md](docs/how-it-works.md).

## Commands

| What | Command |
|---|---|
| Build the app (no install) | `cd apps/mantiza && python3 scripts/make_secrets.py && xtool dev build` |
| Build and install | `cd apps/mantiza && sh scripts/build.sh` (iPhone connected and unlocked) |
| Build the firmware | `cd firmware/mantiza-device && pio run` |
| Check the Python scripts | `python3 -m py_compile apps/mantiza/scripts/*.py tools/*/*.py` |

On Windows the app builds inside WSL. There is no simulator path and no unit-test suite for the
app; behaviour is checked on a real iPhone.

## Rules

- **Public iOS APIs only.** Nothing private, nothing needing a jailbreak or Developer Mode at run
  time, nothing the App Store would reject.
- **Route order:** Siri for Siri's jobs, then iOS directly, then the AI screen route.
- **Fix failures in the shared layer**, never by special-casing one prompt, app or screen.
- **Never weaken the safety code:** `Approvals.swift`, `BlockedApps.swift`, `Money.swift`. Mantiza
  must never see a payment screen, type a PIN, code, card number or password, or approve a payment.
- **Never read, print or commit secrets.** Don't open `keys.env` or `Secrets.swift`; don't put keys
  in code, logs, tests or examples.
- **Write new code.** Don't copy code from other projects. Don't add dependencies without an
  issue that approves them.
- **Keep comments in the existing style:** plain English, explaining why, naming the evidence.
- **Keep the firmware and app command channel in step** (`DeviceLink.swift` and
  `firmware/mantiza-device/src/main.cpp`).
- **Don't change** `LICENSE.md`, `CLA.md`, `TRADEMARKS.md` or `.github/workflows/cla.yml` unless the
  maintainer asks.
