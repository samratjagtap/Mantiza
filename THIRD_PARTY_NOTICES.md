# Third-party notices

Mantiza's own code is under the [Functional Source License](LICENSE.md). This repository contains no
copies of anyone else's code. The **StickS3 firmware** is built together with the libraries below,
which PlatformIO downloads at build time. A firmware file built from this repository contains parts
of them, under their own licenses.

The iPhone app uses only Apple's frameworks (part of iOS) and no third-party libraries.

| Component | Version | License | Copyright |
|---|---|---|---|
| [M5Unified](https://github.com/m5stack/M5Unified) | 0.3.0 | MIT | © 2021 M5Stack |
| [M5GFX](https://github.com/m5stack/M5GFX) (used by M5Unified) | 0.3.0 | MIT | © 2021 M5Stack |
| [M5PM1](https://github.com/m5stack/M5PM1) | 1.0.7 (commit `315d289`) | MIT | © 2025 M5Stack Technology CO LTD |
| [NimBLE-Arduino](https://github.com/h2zero/NimBLE-Arduino) | 1.4.3 | Apache-2.0 | h2zero; includes work by Neil Kolban and the Apache Mynewt NimBLE project (The Apache Software Foundation) |
| [Arduino core for ESP32](https://github.com/espressif/arduino-esp32) | 2.0.17 | LGPL-2.1-or-later | © Arduino Team, Espressif Systems and others |
| [ESP-IDF](https://github.com/espressif/esp-idf) (inside the Arduino core) | 4.4.7 | Apache-2.0 | © Espressif Systems (Shanghai) Co., Ltd. and others |

The exact versions are pinned in [`firmware/mantiza-device/platformio.ini`](firmware/mantiza-device/platformio.ini)
(platform `espressif32@6.12.0`).

## The LGPL and the firmware

The Arduino core for ESP32 is under the GNU Lesser General Public License 2.1. If you give someone a
device or a firmware file built from this repository, the LGPL requires that they can rebuild the
firmware with a changed version of that library. Mantiza's firmware source is public in this
repository and builds with PlatformIO, which makes that possible. Give them this notice and a link
to this repository with the device or file.

## License texts

- MIT: https://opensource.org/license/mit
- Apache-2.0: https://www.apache.org/licenses/LICENSE-2.0
- LGPL-2.1: https://www.gnu.org/licenses/old-licenses/lgpl-2.1.html

## Tools that are not part of Mantiza

These build Mantiza but are not included in it: [xtool](https://github.com/xtool-org/xtool) (MIT),
[PlatformIO](https://github.com/platformio/platformio-core) (Apache-2.0), Apple's Xcode and iOS SDK
(Apple's terms).
