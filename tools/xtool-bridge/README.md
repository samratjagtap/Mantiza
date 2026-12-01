# iPhone bridge for WSL

On Windows, xtool runs inside WSL (Ubuntu), which can't see USB devices. This bridge lets WSL use
the iPhone connection that Apple's **Apple Devices** app already has: it serves `/var/run/usbmuxd`
inside WSL and forwards each connection to Apple's service on `127.0.0.1:27015` in Windows.

| File | What it does |
|---|---|
| `iphone-bridge.sh` | Run as root in WSL; listens on `/var/run/usbmuxd` (needs `socat`) |
| `usbmux-pipe.sh` | Started for each connection; runs the Windows side |
| `usbmux_pipe.py` | Runs with Windows Python and connects to Apple Devices |

Start it from PowerShell and leave the window open:
```powershell
wsl -d Ubuntu-24.04 -u root -- sh "/mnt/c/<path to your clone>/tools/xtool-bridge/iphone-bridge.sh"
```
Full setup: [docs/build-windows.md](../../docs/build-windows.md).
