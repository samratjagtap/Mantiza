# Debug inbox

Development builds of Mantiza can send a **report of every task** to your computer over Wi-Fi: the
request, the plan, each step with its time and screenshot, the device log and the result. It is the
fastest way to see why a task went wrong, and what to attach (with care) to a bug report.

## How it works

1. **On the phone** ([`RunLog.swift`](../../apps/mantiza/Sources/Mantiza/RunLog.swift)): every task
   saves its report. Reports go to the address in `Secrets.debugInbox`. If the computer can't be
   reached, they wait on the phone and go out after the next task, or the next time Mantiza opens.
2. **On your computer** (`inbox.py`, port 8765): reports are saved in
   `~/.mantiza/runs/<date>_<time>_<id>/` as `run.json` plus `step-NN.jpg`, **outside the repository**.
   Each request must carry the shared token in `~/.mantiza/debug-token`, which
   `make_secrets.py` creates and builds into the app.
3. **`runs.py`** lists the reports and keeps a ledger (`~/.mantiza/runs/ledger.md`).

## Turning it on or off

In `keys.env`:

| `DEBUG_INBOX=` | What happens |
|---|---|
| empty | On Windows: this PC's Wi-Fi/LAN address on port 8765. On a Mac or Linux: off |
| `http://<host>:8765` | Reports go to that address |
| `off` | No reports. The app records and sends nothing |

The address is built into the app. If your router gives the computer a new address, build and
install again.

## Use

```sh
pythonw tools/debug-inbox/inbox.py                 # Windows, no window (or: python ... to see it)
python3 tools/debug-inbox/inbox.py                 # Mac / Linux
curl http://127.0.0.1:8765/ping                    # answers: mantiza-inbox

python tools/debug-inbox/runs.py new               # reports not looked at yet, oldest first
python tools/debug-inbox/runs.py show <run>        # one report: prompt, plan, steps, device log, result
python tools/debug-inbox/runs.py mark <run> fixed|worked|needs-info|open "<note>"
python tools/debug-inbox/runs.py all               # every report with its status
```

**The first time on Windows:** if Windows asks whether Python may use the network, allow it on
**private** networks only. Otherwise the phone can't reach the inbox.

## Privacy

- Screenshots can show private chats, names and notifications. **Read every screenshot before you
  share a report**, and never attach one to a public issue without checking it.
- The phone sends reports over plain HTTP on your local network, protected only by the token. Use
  the inbox on Wi-Fi you trust, and set `DEBUG_INBOX=off` everywhere else.
- Payment screens are never in a report: Mantiza stops watching before them.
