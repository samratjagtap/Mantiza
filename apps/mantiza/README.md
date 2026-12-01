# Mantiza app (iPhone)

The iPhone app: the agent, its screens, the widget and the Live Activity. It is a Swift package
built with [xtool](https://github.com/xtool-org/xtool). For how it all fits together, see
[docs/how-it-works.md](../../docs/how-it-works.md).

## Build

You need the setup from [build-windows.md](../../docs/build-windows.md) or
[build-mac.md](../../docs/build-mac.md), and a `keys.env` ([example](keys.env.example)).

```sh
sh scripts/build.sh                                      # keys → Secrets.swift, then build, sign, install
python3 scripts/make_secrets.py && xtool dev build       # build only, nothing installed
```

| Requirement | Why |
|---|---|
| iOS 27 SDK (Xcode 27) | ScreenCaptureKit on iPhone needs iOS 27 |
| Swift 6 toolchain, Swift 5 language mode | Set per target in [`Package.swift`](Package.swift) |
| No third-party packages | Only Apple's frameworks |

**Bundle ID:** `xtool.yml` says `com.samratjagtap.Mantiza`. You don't need to change it: xtool gives
every developer their own copy (`XTL-<id>.com.samratjagtap.Mantiza`) with its own App Group. The
app works out its App Group from its bundle ID at runtime ([`Shared.swift`](Sources/MantizaKit/Shared.swift)).

## Files

**`Sources/Mantiza`: the app**

| File | What it does |
|---|---|
| `MantizaApp.swift` | App entry and tabs; what happens when the app opens or a task ends |
| `Agent.swift` | Runs a task: the plan, then each step through Siri, iOS directly, or the AI screen loop |
| `Actions.swift` | The plan's step types and the direct iOS routes (calls, messages, alarms, calendar…) |
| `Brains.swift` | The two AI models (the fast brain through OpenAI or OpenRouter, the big brain through Gemini) and their prompts |
| `ScreenCapture.swift` | Screen sharing (ScreenCaptureKit): keeps the newest frame and notices when the screen settles |
| `ScreenReader.swift` | Apple's on-phone text recognition: the text on screen and where it is |
| `Pointer.swift` | The hands: screen points to pointer moves; tap, press and hold, scroll, swipe, back, start sharing |
| `DeviceLink.swift` | The Bluetooth link to the StickS3's command channel (its IDs must match the firmware) |
| `Approvals.swift` | Asks before risky actions, as a notification and in the Task tab |
| `Money.swift` | Payment detection and the hand-over at the pay button |
| `BlockedApps.swift` | Apps Mantiza never opens (banking, payments, passwords) |
| `Routines.swift` | Learned routines: a screen task recorded once and replayed without the AI |
| `AppNotes.swift` | Short lessons Mantiza learns about each app |
| `PhoneState.swift` | Phone settings read straight from iOS, to check results |
| `Net.swift` | Internet quality as the AI calls see it (weak-internet mode) |
| `Schedules.swift` | Tasks at set times |
| `Notifications.swift` | Taps on Mantiza's notifications (approvals, choices, schedules) |
| `Voice.swift` | Speaks results and listens to spoken requests |
| `Chime.swift` | The soft sounds for a finished task and for notifications |
| `LiveStatus.swift` | The Live Activity for the running task |
| `Intents.swift`, `AppShortcuts.swift` | App Intents for Siri, Shortcuts and Control Centre (not active yet, see below) |
| `Chats.swift`, `ChatViews.swift` | The Task tab as a chat, with history |
| `Views.swift`, `DeviceViews.swift` | The other screens, and the Device tab |
| `RunLog.swift` | Development only: task reports to the [debug inbox](../../tools/debug-inbox/README.md) |

**`Sources/MantizaKit`: shared by the app and the widget.** The look (`Theme.swift`,
`Pixels.swift`), App Group storage (`Shared.swift`), requests from Siri and the widget
(`Inbox.swift`) and the Live Activity's data (`TaskActivity.swift`).

**`Sources/MantizaWidget`**: the Home Screen and Lock Screen widget.

**`scripts/`**

| Script | What it does |
|---|---|
| `build.sh` | Runs `make_secrets.py`, then `xtool dev` |
| `make_secrets.py` | Writes the git-ignored `Secrets.swift` from `keys.env`, and copies `Intents.swift` into the widget |
| `make_intents.py` | Writes the App Intents index; it still needs a way to run without a Mac |

## Known gaps

- **Siri ("Hey Siri, ask Mantiza"), the Control Centre button and the Shortcuts action** are written,
  but iOS doesn't list them. They need an App Intents index, and today only Apple's tools on a Mac
  make one.
- **Typing non-English text** isn't handled yet.
- **The "Share Entire Screen" position** was measured on an iPhone 14 Plus and scaled for other
  screens. Other models may need it measured.
- **Approval buttons are on the phone only.** Showing them on the StickS3's screen needs a firmware
  update.
