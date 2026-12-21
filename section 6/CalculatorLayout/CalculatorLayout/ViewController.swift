//
//  ViewController.swift
//  Calculator Layout iOS13
//
//  Created by Angela Yu on 01/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var resultLabel: UILabel!

    /// Text currently shown on the display (what the user is typing or the last result).
    private var displayText = "0" {
        didSet { resultLabel.text = displayText }
    }

    /// Numeric value of the display.
    private var displayValue: Double {
        get { Double(displayText) ?? 0 }
        set { displayText = format(newValue) }
    }

    /// Left-hand operand stored when an operator is pressed.
    private var storedValue: Double?
    /// Operator waiting for its right-hand operand.
    private var pendingOperation: String?
    /// True when the next digit should start a new number instead of appending.
    private var isTypingNumber = false

    override func viewDidLoad() {
        super.viewDidLoad()
        resultLabel.text = displayText
    }

    // MARK: - Digits

    @IBAction func numberPressed(_ sender: UIButton) {
        guard let digit = sender.currentTitle else { return }

        if isTypingNumber {
            // Avoid leading zeros like "007"
            displayText = displayText == "0" ? digit : displayText + digit
        } else {
            displayText = digit
            isTypingNumber = true
        }
    }

    @IBAction func decimalPressed(_ sender: UIButton) {
        if !isTypingNumber {
            displayText = "0."
            isTypingNumber = true
        } else if !displayText.contains(".") {
            displayText += "."
        }
    }

    // MARK: - Functions

    @IBAction func percentButtonPressed(_ sender: UIButton) {
        displayValue /= 100
        isTypingNumber = false
    }

    @IBAction func changeSignPressed(_ sender: UIButton) {
        if displayText.hasPrefix("-") {
            displayText.removeFirst()
        } else if displayText != "0" {
            displayText = "-" + displayText
        }
    }

    @IBAction func cancelAllPressed(_ sender: UIButton) {
        storedValue = nil
        pendingOperation = nil
        isTypingNumber = false
        displayText = "0"
    }

    // MARK: - Operations

    /// Handles ÷, ×, - and +. Chained operations (e.g. 2 + 3 × 4) are evaluated left to right.
    @IBAction func operationPressed(_ sender: UIButton) {
        guard let symbol = sender.currentTitle else { return }

        // Only compute if the user entered a new operand; this lets them change the operator.
        if isTypingNumber {
            calculatePending()
        }
        storedValue = displayValue
        pendingOperation = symbol
        isTypingNumber = false
    }

    @IBAction func equalsPressed(_ sender: UIButton) {
        calculatePending()
        storedValue = nil
        pendingOperation = nil
        isTypingNumber = false
    }

    // MARK: - Helpers

    private func calculatePending() {
        guard let lhs = storedValue, let operation = pendingOperation else { return }
        let rhs = displayValue

        switch operation {
        case "+": displayValue = lhs + rhs
        case "-": displayValue = lhs - rhs
        case "×": displayValue = lhs * rhs
        case "÷":
            if rhs == 0 {
                displayText = "Error"
            } else {
                displayValue = lhs / rhs
            }
        default: break
        }
    }

    /// Shows whole numbers without ".0" and limits decimals to avoid floating-point noise.
    private func format(_ value: Double) -> String {
        if value.isNaN || value.isInfinite { return "Error" }
        if value == value.rounded() && abs(value) < 1e15 {
            return String(Int(value))
        }
        return String(format: "%.10g", value)
    }
}
