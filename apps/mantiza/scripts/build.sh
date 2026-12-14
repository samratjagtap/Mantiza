#!/bin/sh
# Build and install Mantiza on the iPhone (run inside WSL Ubuntu with the iPhone bridge running, or
# on a Mac; phone connected and unlocked).
set -e
cd "$(dirname "$0")/.."
# On a Mac where xcode-select points at the Command Line Tools, their swift has no --swift-sdk and
# xtool stops with "Unknown option '--swift-sdk'" (seen with Xcode 27.2 and xtool 1.24.0). Use
# Xcode's toolchain instead, without changing the machine-wide setting.
if [ "$(uname)" = Darwin ] && [ -z "$DEVELOPER_DIR" ] && \
   xcode-select -p 2>/dev/null | grep -q CommandLineTools && [ -d /Applications/Xcode.app ]; then
    export DEVELOPER_DIR=/Applications/Xcode.app/Contents/Developer
fi
python3 scripts/make_secrets.py
xtool dev
