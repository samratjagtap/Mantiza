# Mantiza device firmware (M5StickS3)

The firmware that turns an M5Stack StickS3 into the iPhone's Bluetooth LE **mouse and keyboard** for the [Mantiza app](../../apps/mantiza/README.md). Type `help` on the serial port (115200 baud) for the commands.

## How it works
- **The mouse sends exact screen positions.** x and y go from 0 to 32767 across the whole screen, so `tap x y` jumps the pointer there in **one report** and clicks.
  - A relative mouse would have to push the pointer into a corner first and then move in small steps: about 1.2 s per tap, and it needs calibration.
  - With the absolute pointer a tap takes about 0.1 s, with no calibration.
- **Prior work:** the same layout (16-bit X/Y, 0..32767) was tested over Bluetooth on an iPhone by [jinwon-int/esp32-iphone-agent #104](https://github.com/jinwon-int/esp32-iphone-agent/issues/104) (2026-10-27).
- **Fallback:** setting `-DABSOLUTE_POINTER=0` in `platformio.ini` builds a relative mouse instead.
- **The device is called "Mantiza"**, and `hello` answers `hi Mantiza battery N% abs 1`, so the app knows which pointer it has.
- **The screen** shows only what matters: iPhone connected, app ready, battery, and **what Mantiza is doing right now** (the app sends `status <text>` at every step). The screen turns off after a minute without news.
- **Mantiza's look on the screen** (same colours and pixel art as the app, from [`images/`](../../images/)):
  - the pixel mantis head and the MANTIZA wordmark
  - an IPHONE light (LINKED / WAITING) and an APP light (READY / NOT OPEN)
  - battery, and what Mantiza is doing
  - the head blinks now and then, a scan line runs through it during a task, and it is dim until the iPhone connects
  - while a task runs, a magenta bar says FRONT BUTTON = STOP
- **Front button = Stop** while a task runs (the app sends `task on` / `task off`; the device sends `stop`).
- **Special keys** (`key <name> [times]`): the keys Apple lists for keyboards in its Accessory Design Guidelines (R32 Update 1, Tables 14-3 and 14-4): `home`, `lock`, `screenshot`, `brighter`, `dimmer`, `louder`, `softer`, `mute`, `playpause`, `next`, `previous`, `siri`, `spotlight`, `globe`, `keyboard`, and `focus` (Do Not Disturb). `key 0x00e9` sends any consumer usage. jinwon-int/esp32-iphone-agent sends some of the same keys over BLE.
- **Holding a key** (`keyhold <name> <ms>`): iOS starts **Siri** only on a long press, like the side button. A short `key siri` does nothing; `keyhold siri 1000` opens Siri (its typing box when Type to Siri is on). Tested on an iPhone 14 Plus with iOS 27.

## After flashing: pair again
Each time the report map changes (version 4: absolute pointer; version 6: special keys), the device clears its old pairings when it starts.
1. On the iPhone: **Settings → Bluetooth → Mantiza → Forget This Device**.
2. Pair **Mantiza** from the same list.
3. Keep **AssistiveTouch** on.

## Build and upload
With [PlatformIO](https://platformio.org/install) (the versions of the platform and libraries are pinned in [`platformio.ini`](platformio.ini)):
```sh
cd firmware/mantiza-device
pio run                     # build only
pio run -t upload           # build and upload; add --upload-port COM4 (Windows) or /dev/cu.usbmodem… (Mac) if needed
pio device monitor          # the serial console: type help
```
The libraries it uses and their licenses: [THIRD_PARTY_NOTICES.md](../../THIRD_PARTY_NOTICES.md).
