# Getting started

From a new StickS3 to Mantiza doing its first task. Plan for about two hours the first time,
mostly downloads.

Mantiza isn't on the App Store yet. Today you build and install it yourself, which means turning on
**Developer Mode** on the iPhone and signing the app with your own Apple Account.

## 1. What you need

| | What | Notes |
|---|---|---|
| 📱 | An **iPhone on iOS 27** or later | Mantiza watches the screen with ScreenCaptureKit, which iPhones have from iOS 27. Tested on an iPhone 14 Plus |
| 🦗 | An **M5Stack StickS3** | The Bluetooth mouse and keyboard. [M5Stack's page](https://docs.m5stack.com/en/core/sticks3) |
| 🔌 | USB-C cables | One for the StickS3; one for the iPhone (for installing) |
| 💻 | A **Windows 11 PC** or an **Apple-silicon Mac** | To build the app and flash the StickS3 |
| 🍎 | An **Apple Account** | Free works (apps last 7 days); paid ($99 a year) lasts a year |
| 🔑 | **API keys**: Google Gemini, plus OpenAI or OpenRouter | You pay those services for what you use |

## 2. Flash the StickS3

1. Install [PlatformIO](https://platformio.org/install): either the **PlatformIO IDE** extension for
   VS Code, or the command line (`pip install platformio`).
2. Plug the StickS3 into the computer and upload the firmware:
   ```sh
   cd Mantiza/firmware/mantiza-device
   pio run -t upload
   ```
   If PlatformIO can't find the device, add `--upload-port` with its port: `COM4` or similar on
   Windows (see Device Manager → Ports), `/dev/cu.usbmodem…` on a Mac (`ls /dev/cu.usb*`).
3. The screen shows the Mantiza head, and its IPHONE light says **WAITING** until you pair it.

More about the firmware and its commands: [firmware README](../firmware/mantiza-device/README.md).

## 3. API keys

Mantiza uses two AI models, with your own keys:

| Key | Used for | Get it |
|---|---|---|
| `GEMINI_API_KEY` | The big brain (Gemini 3.5 Flash-Lite): plans tasks and looks at the screen. **Required** | [Google AI Studio](https://aistudio.google.com/apikey) |
| `OPENAI_API_KEY` **or** `OPENROUTER_API_KEY` | The fast brain (Luna Decisions): picks each tap. **One of them is required** | [OpenAI](https://platform.openai.com/api-keys) or [OpenRouter](https://openrouter.ai/keys) |

1. Make a folder named `.mantiza` in your home folder (`C:\Users\<you>\.mantiza` on Windows,
   `~/.mantiza` on a Mac).
2. Copy [`apps/mantiza/keys.env.example`](../apps/mantiza/keys.env.example) into it as `keys.env`
   and fill in your keys.

The keys stay **outside the repository**. At build time, `scripts/make_secrets.py` copies them into
`Sources/Mantiza/Secrets.swift`, which git ignores. They end up inside the app on your phone, so
**never share an app you built**.

> [!WARNING]
> Never paste a key into an issue, a pull request, a commit or a chat. If a key leaks, delete it
> in the provider's dashboard and make a new one.

## 4. Build and install the app

- **Windows:** [build-windows.md](build-windows.md)
- **Mac:** [build-mac.md](build-mac.md)

## 5. Set up the iPhone

Follow [iPhone settings](iphone-setup.md): AssistiveTouch, pairing the StickS3, Type to Siri, and
the permissions. About 5 minutes. The 🔴 Required rows matter: most "the tap missed" problems are
one of them.

## 6. First run

1. Open Mantiza. Allow Bluetooth and notifications.
2. **Device tab:**
   - It should say **Ready ✅**.
   - Under Pointer: **"Jumps straight to each point"**.
   - Under Eyes, tap **Start**. The StickS3 taps **Share Entire Screen** in Apple's picker, and iOS
     shows its red recording indicator.
3. **Task tab:** type or say a request and tap **Go**. Good first ones:
   - "Turn on the flashlight" (iOS directly)
   - "Set a timer for 5 minutes" (through Siri)
   - "Open YouTube and search for lo-fi music" (the AI screen route)

Watch the first few tasks. Press the StickS3's **front button** (or Stop on the Lock Screen) to
stop a task at once.

## Troubleshooting

| Problem | Fix |
|---|---|
| The Device tab doesn't say Ready | StickS3 on and paired (Settings → Accessibility → Touch → AssistiveTouch → Devices). After flashing new firmware, **Forget This Device** and pair again |
| Taps land in the wrong place | Check the 🔴 Required rows in [iPhone settings](iphone-setup.md), especially Tracking Sensitivity at max and Snap to Item off |
| "No Gemini key" or "No OpenAI or OpenRouter key" | Step 3, then build and install again |
| Siri tasks fall back to slower routes | Turn on Type to Siri |
| The app stopped opening after a week | Free Apple Account: build and install again |
| Something else | [SUPPORT.md](../SUPPORT.md) |

## Next

- [How Mantiza works](how-it-works.md): the routes, the two brains, safety and privacy
- [CONTRIBUTING.md](../CONTRIBUTING.md): help make it better
