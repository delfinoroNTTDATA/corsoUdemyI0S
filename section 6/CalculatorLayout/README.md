# CalculatorLayout

A calculator screen built with nested stack views, then made to work: digits, decimal point, **AC**, **+/-**, **%** and the four operations, with chained calculations and a division-by-zero "Error".

**What it covers**
- Laying out a button grid with nested horizontal and vertical `UIStackView`s
- Reading which button was tapped with `sender.currentTitle` (one `@IBAction` shared by many buttons)
- Property observers (`didSet`) and computed properties (`get`/`set`) to keep the display in sync
- Optionals with `guard let` and `??`, and a `switch` over the operator symbol
- Formatting a `Double` for display (`String(format:)`)
