# Build and install Mantiza on a Mac

Mantiza is a Swift package built with [xtool](https://github.com/xtool-org/xtool) (there is no
Xcode project), so the Mac uses the same build as Windows. Xcode is still needed for its iPhone SDK.

> [!NOTE]
> The Mac route follows xtool's macOS guide but hasn't been tested on a Mac by the maintainer yet.
> If something here is wrong, please [open an issue](https://github.com/samratjagtap/Mantiza/issues/new/choose).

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

## 2. xtool

```sh
brew install xtool-org/tap/xtool        # or download xtool.app from its GitHub releases
xtool setup                             # signs in with your Apple Account
```

## 3. Get the code

```sh
cd ~/Desktop
git clone https://github.com/samratjagtap/Mantiza.git
```

## 4. Add your API keys

See [Getting started → API keys](getting-started.md#3-api-keys): create `~/.mantiza/keys.env` from
[`keys.env.example`](../apps/mantiza/keys.env.example).

On a Mac, `make_secrets.py` can't look up your Mac's network address, so task reports to the
[debug inbox](../tools/debug-inbox/README.md) stay off unless you set
`DEBUG_INBOX=http://<your Mac's IP>:8765` in `keys.env`.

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
