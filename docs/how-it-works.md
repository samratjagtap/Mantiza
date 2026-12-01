# How Mantiza works

Mantiza has three parts:

| Part | What it is | Where |
|---|---|---|
| **The app** | An iPhone app with the agent inside: it plans each task, watches the screen and decides what to do | [`apps/mantiza`](../apps/mantiza/) |
| **The device** | An M5Stack StickS3 that the iPhone sees as a Bluetooth **mouse and keyboard** | [`firmware/mantiza-device`](../firmware/mantiza-device/) |
| **The AI** | Two models, called with the user's own API keys | Google Gemini, and OpenAI or OpenRouter |

iOS doesn't let one app tap inside another. It does let a Bluetooth mouse do it, through
AssistiveTouch. So the app works out *where* to tap, and the StickS3 does the tapping and typing.
Everything uses public iOS features: no jailbreak and no private APIs.

## The three routes, in order

Each request goes down the first route that can do it:

1. **Siri.** What Siri already does well (alarms, timers, phone settings, weather, notes, music)
   goes to Siri itself. The StickS3 holds the Siri key for a second, types the request (Type to
   Siri) and Mantiza reads Siri's answer.
2. **iOS directly.** Calls, WhatsApp and SMS messages, email, directions, calendar events,
   reminders, the flashlight, brightness and the hardware keys go through iOS links and frameworks.
   They need no screen and no AI.
3. **The AI screen route.** For everything else, Mantiza looks at the screen and acts like a
   person would.

## A task on the AI screen route

1. **Plan.** The big brain turns the request into steps: which app, the goal, the exact text to
   type, and whether it needs the user's OK.
2. **Eyes on.** If screen sharing is off, Mantiza shows Apple's screen-sharing picker and the device
   taps "Share Entire Screen". iOS shows its red recording indicator the whole time.
3. **Open the app** with the keyboard (Home, Search, the app's name, Return). No AI needed.
4. **Each step:**
   - Wait until the screen stops changing.
   - Read the text on screen with Apple's on-phone text recognition, and number each piece.
   - Ask both brains at the same time:
     - The **fast brain** (OpenAI's Luna Decisions, directly or through OpenRouter) picks a
       numbered item to tap, or type, scroll or done, with how sure it is.
     - The **big brain** (Gemini 3.5 Flash-Lite) looks at the picture. It can choose any move: tap,
       press and hold, type, scroll, swipe, go back, wait, done, or "can't get there".
   - If the fast brain is sure enough, the device acts on its answer. Otherwise the big brain's
     answer decides.
   - "Done" counts only when both brains agree, or one is very sure.
5. **Check.** Where iOS can tell (an alarm, the flashlight, the app in front), Mantiza checks the
   result instead of trusting the AI.

**Learned routines:** a screen task that worked is saved. The next time, Mantiza replays it
without the AI, and falls back to the AI if the screen looks different.

## Safety

- **Asks first.** Before paying, buying, ordering, moving money, deleting or posting publicly,
  Mantiza asks. The question shows as a notification (long-press it for Approve / Decline) and in
  the Task tab. No answer within the time limit counts as "no". A message or call you asked for
  goes without a second question: you already said what to send.
- **Blocked apps.** Mantiza never opens or works in banking, payment, password and authenticator
  apps. The check runs before a task and every time an app opens, so no plan or AI answer can get
  around it. The list is in the Device tab.
- **Stops when unsure.** If a tap doesn't change the screen twice, if screen sharing stops, or if
  iOS pauses the app, Mantiza stops instead of tapping blind.
- **Stop button.** The front button on the StickS3, and Stop on the Live Activity, end a task at
  once.
- **Never turn on "Confirm with AssistiveTouch".** It would let the device confirm Apple Pay and
  purchases ([iPhone settings](iphone-setup.md)).

## Payments

Mantiza fills the cart and goes to checkout. **The payment itself is always the user's.**

1. At the button that starts the payment (Place Order, Pay ₹165…), Mantiza reads the total and the
   payment method from the screen.
2. With a UPI app or a card, it shows "Pay ₹165 on Blinkit?" with a soft sound, **stops screen
   sharing**, and only then taps. The payment app opens, and the user pays with their own PIN or
   Face ID.
3. With cash on delivery, a wallet balance or pay-later, nothing of the user's would follow the
   tap, so Mantiza asks first (Approve / Decline).
4. If a payment screen shows up anyway (a PIN pad, card form, one-time code, Apple Pay sheet or a
   UPI app's screen-sharing warning), Mantiza stops watching before that picture reaches the AI.

Mantiza never sees a payment screen, never types a PIN, code, card number or password, and never
taps inside a payment app. This follows RBI's rule that every digital payment needs the payer's own
second factor, and UPI apps refuse to pay while the screen is shared. The code is in
[`Money.swift`](../apps/mantiza/Sources/Mantiza/Money.swift).

## Privacy: what leaves the phone

| What | Where it goes |
|---|---|
| Screenshots of the screen during a task, and the text read from it | The AI services you set keys for (Google Gemini; OpenAI or OpenRouter), under your accounts and their terms |
| Your request | The same AI services |
| Chats, learned routines, habits, schedules | Stay on the phone |
| Task reports with screenshots | Only in development builds with the debug inbox on, and only to your own PC ([debug inbox](../tools/debug-inbox/README.md)) |

Payment screens never leave the phone (see above). Keep in mind that whatever is on screen during
a task, such as a chat, is in the screenshots the AI sees.

## Other ways in

- **Microphone** on the Task screen; the Lock Screen widget opens Mantiza already listening.
- **Live Activity:** the running task on the Lock Screen and as a banner, with Stop.
- **Widget:** one-tap tasks, the ones you usually ask around this time first.
- **Schedules:** tasks at set times, made in chat or in Device → Schedules.
- **Not yet working:** "Hey Siri, ask Mantiza", the Control Centre button and the Shortcuts action
  are written as App Intents, but iOS only lists them once an App Intents index is packed into the
  app, and that index is currently made only by Apple's tools on a Mac.

## Where things are in the code

See the [app README](../apps/mantiza/README.md) for a map of the source files, and the
[firmware README](../firmware/mantiza-device/README.md) for the device's commands.
