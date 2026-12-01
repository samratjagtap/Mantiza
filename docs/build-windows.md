# Build and install Mantiza on Windows (no Mac needed)

[xtool](https://github.com/xtool-org/xtool) builds, signs and installs iPhone apps from Windows
through WSL (Linux inside Windows). It uses Apple's own iPhone SDK, unpacked from the Xcode
download. Tested on Windows 11 with Ubuntu 24.04, xtool 1.24.0, Swift 6.4 and Xcode 27.1.

**Time:** about an hour the first time, mostly downloads. After that, a build and install takes
about a minute.

> [!NOTE]
> On a Mac, follow [build-mac.md](build-mac.md) instead.

## 1. Apple account

Make a **separate Apple Account for development** at [account.apple.com](https://account.apple.com),
then sign in once at [developer.apple.com](https://developer.apple.com) and accept the terms.
- **Why separate:** xtool signs in the way Xcode does, not through a public Apple API. Keep your main
  iCloud account out of it.
- Don't turn on Advanced Data Protection for it: the sign-in code may never arrive
  ([xtool #407](https://github.com/xtool-org/xtool/issues/407)).
- Your iPhone stays signed in to your main account.

**Free account limit:** apps you install stop opening after **7 days**. Build and install again to
renew. A paid Apple Developer Program membership ($99 a year) makes it a year.

## 2. Downloads on Windows

1. **Xcode 27.1** (`.xip`) from [developer.apple.com/download/all](https://developer.apple.com/download/all/?q=Xcode).
   Download it in the browser. Pick the release, not a beta.
2. **Apple Devices** from the Microsoft Store.
3. **Python 3** for Windows from [python.org](https://www.python.org/downloads/) (the iPhone bridge
   uses it). Tick "Add python.exe to PATH".
4. **Git for Windows** from [git-scm.com](https://git-scm.com/download/win).
5. Plug in the iPhone, unlock it, tap **Trust**, and check that it shows in **Apple Devices**.

> [!WARNING]
> Turn off **Personal Hotspot** on the iPhone while it is connected. With hotspot on, Windows
> doesn't list the iPhone.

## 3. Ubuntu in WSL

In PowerShell: `wsl --install -d Ubuntu-24.04` (skip if you have it). Run everything below
**inside Ubuntu** (`wsl -d Ubuntu-24.04`) unless it says PowerShell.

**Packages:**
```sh
sudo apt-get update
sudo apt-get install -y usbmuxd libimobiledevice-utils libfuse2t64 socat zip curl python3 \
  binutils git gnupg2 libc6-dev libcurl4-openssl-dev libedit2 libgcc-13-dev libncurses-dev \
  libpython3-dev libsqlite3-0 libstdc++-13-dev libxml2-dev libz3-dev pkg-config tzdata unzip zlib1g-dev
```

**If downloads fail with "Could not resolve host"**, fix WSL's DNS:
```sh
sudo sh -c 'printf "\n[network]\ngenerateResolvConf=false\n" >> /etc/wsl.conf'
sudo rm -f /etc/resolv.conf
sudo sh -c 'printf "nameserver 1.1.1.1\nnameserver 8.8.8.8\n" > /etc/resolv.conf'
```

**Swift 6.4** (with [swiftly](https://www.swift.org/install/linux/)):
```sh
curl -O https://download.swift.org/swiftly/linux/swiftly-$(uname -m).tar.gz
tar zxf swiftly-$(uname -m).tar.gz
./swiftly init --assume-yes --skip-install
. ~/.local/share/swiftly/env.sh
swiftly install 6.4 --use --assume-yes
swift --version          # Swift version 6.4.x
```

**xtool:**
```sh
curl -fL "https://github.com/xtool-org/xtool/releases/latest/download/xtool-$(uname -m).AppImage" -o xtool
chmod +x xtool && sudo mv xtool /usr/local/bin/
xtool --version
```

## 4. Get the code

Clone it on the Windows side, so Windows tools (Python, PlatformIO, your editor) can use it too.
In PowerShell:
```powershell
cd $HOME\Desktop
git clone https://github.com/samratjagtap/Mantiza.git
```
From Ubuntu, that folder is `/mnt/c/Users/<your Windows user name>/Desktop/Mantiza`.

## 5. Connect the iPhone to Ubuntu (the bridge)

Ubuntu can't see USB devices by itself. The bridge in [`tools/xtool-bridge`](../tools/xtool-bridge/)
lets Ubuntu use the iPhone connection that the **Apple Devices** app already has. (xtool's own
guide uses usbipd instead, which needs admin rights.)

Start it from PowerShell and **leave that window open**:
```powershell
wsl -d Ubuntu-24.04 -u root -- sh "/mnt/c/Users/<your Windows user name>/Desktop/Mantiza/tools/xtool-bridge/iphone-bridge.sh"
```
Check it from Ubuntu in a second window:
```sh
xtool devices            # <your iPhone> [usb]: <udid>
idevicepair validate     # SUCCESS: Validated pairing ...
```

## 6. Sign in and install the iPhone SDK

```sh
cp "/mnt/c/Users/<your Windows user name>/Downloads/Xcode_27.1.xip" ~/    # faster than reading from C:
xtool sdk install ~/Xcode_27.1.xip       # about 10 minutes
xtool auth login                         # 1 (Password), then the dev account's email, password and code
swift sdk list                           # shows: darwin
rm ~/Xcode_27.1.xip
```

## 7. Add your API keys

See [Getting started → API keys](getting-started.md#3-api-keys). In short: create
`C:\Users\<you>\.mantiza\keys.env` from [`keys.env.example`](../apps/mantiza/keys.env.example).
`make_secrets.py` finds it from Ubuntu too.

## 8. Build and install

iPhone plugged in and unlocked, bridge running:
```sh
cd "/mnt/c/Users/<your Windows user name>/Desktop/Mantiza/apps/mantiza"
sh scripts/build.sh
```
`build.sh` writes `Sources/Mantiza/Secrets.swift` from your keys (it is git-ignored), then runs
`xtool dev`, which builds, signs and installs the app.

Only checking that it compiles? `python3 scripts/make_secrets.py && xtool dev build`.

**On the iPhone, the first time:**
1. **Settings → Privacy & Security → Developer Mode → On**, restart, then **Turn On**. (Needed for
   any app you build yourself.)
2. **Settings → General → VPN & Device Management** → your dev account → **Trust**.
3. Open Mantiza.

Then set up the iPhone: [iPhone settings](iphone-setup.md).

## Every time

1. Plug in and unlock the iPhone. Hotspot off.
2. Start the bridge (step 5) and leave it open.
3. In Ubuntu: `cd` to `apps/mantiza` and run `sh scripts/build.sh`.

## Troubleshooting

| Problem | Fix |
|---|---|
| `Could not resolve host` in Ubuntu | The DNS fix in step 3 |
| `xtool devices` waits, or `No device found` | Unlock the iPhone and plug it in again. Personal Hotspot off. Check that Apple Devices lists it and the bridge window is still running |
| `Executable "zip" is not found` | `sudo apt-get install zip` |
| `keys.env not found` | Step 7. Or set `MANTIZA_KEYS=/path/to/keys.env` |
| "Untrusted Developer" | Step 8, item 2 |
| The app stopped opening after a week | The free account limit: build and install again |
| The sign-in code never arrives | Use a dev account without Advanced Data Protection |

## Sources

- [xtool](https://github.com/xtool-org/xtool) and its [Linux/WSL guide](https://github.com/xtool-org/xtool/blob/main/Documentation/xtool.docc/Installation-Linux.md)
- [Swift on Linux (swiftly)](https://www.swift.org/install/linux/)
- [libimobiledevice and usbmuxd](https://libimobiledevice.org/)
