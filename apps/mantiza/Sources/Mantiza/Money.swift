import CoreGraphics
import Foundation

/// Money: Mantiza fills the cart and, with your OK, taps the button that starts the payment. The
/// payment itself is always yours: right after that button, Mantiza stops screen sharing and hands
/// over ("Your turn"). It never looks at a payment screen, never sends one to the AI or the task
/// reports, never types a PIN, code or card number and never taps inside a payment app.
/// Why: RBI's rules (in force from 1 April 2026) want the payer's own second factor (PIN, Face ID,
/// code) for every digital payment, and UPI apps (Google Pay, PhonePe…) refuse to pay while the
/// screen is shared, to protect people from screen-sharing scams.
enum Money {
    /// Words in a request or goal that mean buying something: the task watches for payment screens
    /// from its first step, before any picture goes to the AI.
    static func isShopping(_ text: String) -> Bool {
        has(text, any: ["buy", "order", "pay", "purchase", "checkout", "check out", "recharge", "subscribe",
                        "book", "reorder", "add money", "donate", "shop"])
    }

    /// A button that spends money: asks first, with the amount. One OK covers the rest of that checkout.
    static func spends(_ label: String) -> Bool {
        startsPayment(label) || has(label, any: [
            "pay", "payment", "buy", "checkout", "check out", "purchase", "place order", "place your order",
            "confirm order", "order now", "subscribe", "book now", "confirm booking", "add money", "recharge",
            "donate", "proceed to pay",
        ])
    }

    /// The button that starts the payment itself (after it, a payment app or payment page opens):
    /// Mantiza taps it, then hands over at once. Choosing how to pay ("Pay using Google Pay UPI",
    /// "Change") is not it.
    static func startsPayment(_ label: String) -> Bool {
        let t = tokens(label)
        if has(label, any: ["pay using", "pay with", "pay via", "pay later", "payment method", "payment methods",
                            "payment option", "payment options", "change", "select", "choose", "add", "edit"]) {
            return false
        }
        // An amount on a button that pays or orders ("Click to pay ₹136", "Order ₹136") starts it too.
        if !amounts(in: label).isEmpty, has(label, any: ["pay", "order", "buy"]) { return true }
        if has(label, any: ["place order", "place your order", "confirm order", "confirm and pay", "confirm pay",
                            "swipe to order", "slide to order", "proceed to pay",
                            "proceed to payment", "pay now", "pay securely", "make payment", "complete payment",
                            "complete purchase", "complete order", "submit order", "slide to pay", "swipe to pay"]) {
            return true
        }
        // "Pay", "Pay ₹136", "Pay Rs 136"
        if t.first == "pay" {
            guard t.count > 1 else { return true }
            let next = t[1]
            return next.allSatisfy(\.isNumber) || ["rs", "inr", "now", "securely"].contains(next)
        }
        return false
    }

    /// Why this screen is a payment screen, in plain words, or nil. `shopping`: the task is buying
    /// something, so PIN, code, card and UPI screens count too (outside a purchase those words also
    /// show in bank texts, "never share your OTP", so only Apple Pay's sheet and a UPI app's
    /// screen-sharing warning count then).
    static func paymentScreen(_ items: [ScreenItem], shopping: Bool) -> String? {
        let text = items.map(\.text).joined(separator: " \n ")
        if has(text, any: ["double click to pay", "double click to confirm", "confirm with side button", "pay with passcode"]) {
            return "Apple Pay is asking you to confirm"
        }
        if has(text, any: ["close screen sharing", "screen sharing app", "screen sharing apps", "stop screen sharing",
                           "screen recording is not allowed", "screen is being shared"]) {
            return "the payment app won't pay while the screen is shared"
        }
        guard shopping else { return nil }
        if has(text, any: ["upi pin", "enter pin", "enter your pin", "enter 4 digit", "enter 6 digit", "mpin"]) {
            return "it asks for your UPI PIN"
        }
        if has(text, any: ["cvv", "card number", "valid thru", "expiry date", "name on card"]) {
            return "it asks for card details"
        }
        if has(text, any: ["otp", "one time password", "verification code", "enter the code"]) {
            return "it asks for a one-time code"
        }
        if has(text, any: ["netbanking", "net banking", "choose account to pay with", "select bank account"]) {
            return "the payment page is open"
        }
        if items.contains(where: { upiID($0.text) }) {
            return "a UPI payment is open"
        }
        return nil
    }

    /// The total to pay as shown on screen ("₹136"): on the button itself ("Pay ₹136"), or next to
    /// "Total" / "To pay". Nil when it can't be read (then the question says to check the amount).
    static func total(label: String, items: [ScreenItem]) -> String? {
        if let a = amounts(in: label).first { return a }
        // Strongest words first; parts of the bill (item total, savings, delivery) are not the total.
        let words = [["grand total", "to pay", "amount payable", "net payable", "bill total", "order total", "total payable"],
                     ["total", "payable"]]
        let parts = ["item total", "items total", "subtotal", "sub total", "mrp", "saved", "savings", "saving",
                     "discount", "delivery", "fee", "charge", "charges", "tip", "handling"]
        for level in words {
            var found: (amount: String, y: CGFloat)?
            for item in items where has(item.text, any: level) && !has(item.text, any: parts) {
                var amount = amounts(in: item.text).last
                if amount == nil {
                    // The amount in its own box beside or just above/below the word "Total".
                    var best: (String, CGFloat)?
                    for other in items where other.number != item.number {
                        guard let a = amounts(in: other.text).first else { continue }
                        let dx = abs(other.center.x - item.center.x), dy = abs(other.center.y - item.center.y)
                        guard dy < item.box.height * 3 else { continue }
                        let d = dx + dy * 2
                        if best == nil || d < best!.1 { best = (a, d) }
                    }
                    amount = best?.0
                }
                // Lowest on screen wins: the bar with the button to pay.
                if let amount, found == nil || item.center.y > found!.y { found = (amount, item.center.y) }
            }
            if let found { return found.amount }
        }
        return nil
    }

    /// How the order will be paid, read from the "Pay using" part of the screen. `userConfirms`: a
    /// payment app or card that asks for the user's PIN, Face ID or code, so Mantiza can tap Pay
    /// without asking. Cash on delivery, wallet balance and pay-later have no step of the user's
    /// after the tap, so Mantiza asks first. Nil: can't tell (Mantiza asks).
    static func method(_ items: [ScreenItem]) -> (name: String, userConfirms: Bool)? {
        let heads = ["pay using", "paying using", "pay with", "paying with", "pay via", "payment method", "payment mode"]
        var region = items
        if let head = items.first(where: { has($0.text, any: heads) }) {
            region = items.filter { i in
                i.number == head.number
                    || (i.center.y > head.center.y && i.center.y - head.center.y < head.box.height * 4
                        && abs(i.box.minX - head.box.minX) < head.box.width * 2)
            }
        }
        let text = region.map(\.text).joined(separator: " \n ")
        let noStep: [(String, [String])] = [
            ("cash on delivery", ["cash on delivery", "pay on delivery", "cod", "cash"]),
            ("pay later", ["pay later", "simpl", "lazypay", "postpaid"]),
            ("wallet balance", ["zomato money", "wallet", "balance"]),
        ]
        let confirms: [(String, [String])] = [
            ("Google Pay", ["google pay", "gpay"]), ("PhonePe", ["phonepe"]), ("Paytm", ["paytm"]), ("BHIM", ["bhim"]),
            ("Apple Pay", ["apple pay"]), ("CRED", ["cred"]), ("UPI", ["upi"]),
            ("card", ["credit card", "debit card", "card"]), ("net banking", ["netbanking", "net banking"]),
        ]
        if let m = noStep.first(where: { has(text, any: $0.1) }) { return (m.0, false) }
        if let m = confirms.first(where: { has(text, any: $0.1) }) { return (m.0, true) }
        return nil
    }

    /// The words on screen at a tap point (frame pixels): the button's real text, which can differ
    /// from how the AI describes it ("Proceed to checkout / Pay button" was really "Place Order",
    /// debug run 2026-11-30_174451).
    static func words(at point: CGPoint, in items: [ScreenItem]) -> [String] {
        items.filter { $0.box.insetBy(dx: -40, dy: -24).contains(point) }.map(\.text)
    }

    /// "₹1,136.50" → 1136.5.
    static func value(_ amount: String) -> Double? {
        Double(amount.filter { $0.isNumber || $0 == "." })
    }

    // MARK: - Helpers

    /// Amounts written with ₹, Rs or INR.
    static func amounts(in text: String) -> [String] {
        let pattern = "(₹|\\bRs\\.?|\\bINR)\\s?([0-9][0-9,]*(\\.[0-9]{1,2})?)"
        guard let re = try? NSRegularExpression(pattern: pattern, options: [.caseInsensitive]) else { return [] }
        let ns = text as NSString
        return re.matches(in: text, range: NSRange(location: 0, length: ns.length)).compactMap { m in
            guard m.numberOfRanges > 2, m.range(at: 2).location != NSNotFound else { return nil }
            return "₹" + ns.substring(with: m.range(at: 2))
        }
    }

    /// A UPI ID on screen (name@okaxis, 98xxxx@ybl…): only a payment app or payment page shows one.
    private static func upiID(_ text: String) -> Bool {
        let handles = "ok[a-z]+|ybl|ibl|axl|paytm|pty[a-z]*|pt[a-z]{3,6}|upi|apl|yapl|axisbank|hdfcbank|icici|sbi|kotak|idfcbank|"
            + "ikwik|freecharge|jupiteraxis|fam|slc|naviaxis|superyes|kbaxis|pingpay|waaxis|wahdfcbank|wasbi|waicici"
        let pattern = "[a-z0-9._-]{2,}@(" + handles + ")(?![a-z0-9.])"
        return text.lowercased().range(of: pattern, options: .regularExpression) != nil
    }

    /// Lowercase words, letters and digits only.
    private static func tokens(_ s: String) -> [String] {
        s.lowercased().unicodeScalars
            .map { CharacterSet.alphanumerics.contains($0) ? Character($0) : " " }
            .split(separator: " ").map { String($0) }
    }

    /// Whether any phrase shows as whole words ("pay" in "Pay ₹136", not in "Payal" or "repayment").
    private static func has(_ text: String, any phrases: [String]) -> Bool {
        let hay = " " + tokens(text).joined(separator: " ") + " "
        return phrases.contains { hay.contains(" " + tokens($0).joined(separator: " ") + " ") }
    }
}
