# Build and install Mantiza on a Mac

Mantiza is a Swift package built with [xtool](https://github.com/xtool-org/xtool) (there is no
Xcode project), so the Mac uses the same build as Windows. Xcode is still needed for its iPhone SDK.

> [!NOTE]
> Tested on an Apple-silicon Mac with Xcode 27.2, xtool 1.24.0 and an iPhone 13 on iOS 27.2. If
> something here is wrong, please [open an issue](https://github.com/samratjagtap/Mantiza/issues/new/choose).

## What you need

- A Mac with **Apple silicon** (M1 or newer). Mantiza needs the **iOS 27 SDK**, which comes with
  **Xcode 27**, and Xcode 27 only runs on Apple-silicon Macs with a recent macOS.
- An Apple Account. A free one works; apps then stop opening after **7 days** until you install
  again. The paid Apple Developer Program ($99 a year) makes it a year.

## 1. Xcode

1. Install **Xcode 27** from the App Store, open it once, and accept the prompts. Tick **iOS** when
   it asks which platforms to install.
2. Check it in Terminal:
   ```sh
   xcrun -sdk iphoneos -show-sdk-path    # ends in iPhoneOS27.x.sdk
   swift --version
   ```
3. If `xcode-select -p` prints `/Library/Developer/CommandLineTools`, the Command Line Tools'
   `swift` is used, and a plain `xtool dev build` stops with `Unknown option '--swift-sdk'`.
   `scripts/build.sh` switches to Xcode for you. To fix it for every command, run
   `sudo xcode-select -s /Applications/Xcode.app`.

## 2. xtool

```sh
brew install xtool-org/tap/xtool        # or download xtool.app from its GitHub releases
xtool setup                             # signs in with your Apple Account
```

- Run `xtool setup` in a Terminal window. It asks questions, so it fails with `Operation
  unsupported` where it can't ask, for example from an editor's or an AI agent's command box.
- With a free Apple Account, pick **1: Password**. **0: API Key** needs the paid Developer Program.
- `HTTP 503` from `gsa.apple.com` means Apple's sign-in server is busy or has paused sign-ins
  after several tries close together. Your password wasn't refused: wait and try again later.

## 3. Get the code

```sh
cd ~/Desktop
git clone https://github.com/samratjagtap/Mantiza.git
```

## 4. Add your API keys

See [Getting started → API keys](getting-started.md#3-api-keys): create `~/.mantiza/keys.env` from
[`keys.env.example`](../apps/mantiza/keys.env.example).

`make_secrets.py` sends task reports to the [debug inbox](../tools/debug-inbox/README.md) at your
Mac's Wi-Fi or LAN address on port 8765. Set `DEBUG_INBOX=off` in `keys.env` to turn that off, or
`DEBUG_INBOX=http://host:port` for another address.

## 5. Build and install

Plug in the iPhone, unlock it and tap **Trust**. Then:
```sh
cd ~/Desktop/Mantiza/apps/mantiza
sh scripts/build.sh
```

**On the iPhone, the first time:**
1. **Settings → Privacy & Security → Developer Mode → On**, restart, then **Turn On**.
2. **Settings → General → VPN & Device Management** → your account → **Trust**.
3. Open Mantiza, then set up the iPhone: [iPhone settings](iphone-setup.md).

## Sources

- [xtool's macOS guide](https://github.com/xtool-org/xtool/blob/main/Documentation/xtool.docc/Installation-macOS.md)
