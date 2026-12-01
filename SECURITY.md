# Security policy

Mantiza can see an iPhone's screen and tap on it. A security bug here can hurt real people, so
please report it privately and give us time to fix it before telling anyone else.

## How to report

**Do not open a public issue, discussion or pull request for a security problem.**

Report it privately on GitHub:
**[Security → Report a vulnerability](https://github.com/samratjagtap/Mantiza/security/advisories/new)**.

Please include:
- what an attacker can do, and what they need first (nearby over Bluetooth, on the same Wi-Fi, a
  web page or message shown on the phone…)
- the steps to reproduce it
- the commit you tested (`git rev-parse --short HEAD`), the iPhone model and iOS version, and the
  StickS3 firmware if it matters
- any fix you suggest

## What happens next

| When | What |
|---|---|
| Within 7 days | We confirm we got your report |
| Within 30 days | We tell you whether we accept it and our plan |
| After the fix | We publish a GitHub security advisory and credit you, unless you'd rather not be named |

Mantiza is maintained by one person, so these are targets, not promises. If you hear nothing in 7
days, add a comment to your report.

We will not take legal action against anyone who reports in good faith, follows this policy, only
tests on devices and accounts they own, and doesn't access, keep or share other people's data.

## Supported versions

Mantiza has no releases yet. Fixes go to the newest commit on `main` only.

## What we especially want to hear about

- **Acting without the user:** anything that makes Mantiza tap, type, send or pay without the user's
  request or approval, including text on the screen (a message, web page or notification) that
  makes the AI follow someone else's instructions ("prompt injection").
- **The payment safeguards:** any way around them. Mantiza must never see a payment screen, type a
  PIN, code or password, or approve a payment ([how they work](docs/how-it-works.md#payments)).
- **The StickS3:** someone nearby controlling the phone through the device, or sending it
  commands, without pairing.
- **Leaks:** screenshots, task reports, contacts or keys reaching anyone other than the user and the
  AI services they chose.

## Known limits (already documented)

- **Development builds contain your API keys.** `scripts/make_secrets.py` compiles the keys from
  your `keys.env` into the app on your own phone. Never share a build you made. Builds for other
  people will need a key server instead.
- **The debug inbox uses plain HTTP on your local network**, protected by a shared token. Use it only
  on Wi-Fi you trust, or turn it off with `DEBUG_INBOX=off` ([debug inbox](tools/debug-inbox/README.md)).
- **Screenshots go to the AI services you configure** (Google Gemini, and OpenAI or OpenRouter),
  under your own accounts and their terms.

Bugs in xtool, M5Stack's libraries, NimBLE or iOS itself belong to those projects. If one affects
Mantiza, tell us too.
