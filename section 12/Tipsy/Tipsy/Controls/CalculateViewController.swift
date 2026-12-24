//
//  ViewController.swift
//  Tipsy
//
//  Created by Angela Yu on 09/09/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit

class CalculateViewController: UIViewController {
    
    @IBOutlet weak var billTextField: UITextField!
    @IBOutlet weak var zeroPrecentButton: UIButton!
    @IBOutlet weak var tenPercentButton: UIButton!
    @IBOutlet weak var twentyPercentButton: UIButton!
    @IBOutlet weak var splitNumberLabel: UILabel!
    
    var bill = Bill(billValue: 0, billTip: (10 / 100), billPerson: 2)
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Chiude la tastiera quando si tocca un punto vuoto dello schermo.
        let tap = UITapGestureRecognizer(target: view, action: #selector(UIView.endEditing(_:)))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    @IBAction func stepperValueChanged(_ sender: UIStepper) {
        splitNumberLabel.text = String(format: "%.0f", sender.value)
        bill.setBillPerson(billPerson: Int(sender.value))
    }
    
    @IBAction func tipChanged(_ sender: UIButton) {
        billTextField.endEditing(true)

        zeroPrecentButton.isSelected = false
        tenPercentButton.isSelected = false
        twentyPercentButton.isSelected = false
        sender.isSelected = true
        if sender.currentTitle! == "0%" {
            bill.setBillTip(billTip: 0.0)
        } else if sender.currentTitle! == "10%" {
            bill.setBillTip(billTip: (10 / 100) )
        } else {
            bill.setBillTip(billTip: (20 / 100))
        }
        
    }
    
    @IBAction func calculatedPressed(_ sender: UIButton) {
        var billValue = billTextField.text ?? "0.0"
        
        if billValue.contains(",") {
            billValue.replace(",", with: ".")
        }
        
        let billResult = bill.generateTotal(billTotal: Double(billValue) ?? 0.0)
        
        bill.setBillValue(billValue: billResult / Double(bill.billPerson))
        
        self.performSegue(withIdentifier: "calculateSplitBill", sender: self)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "calculateSplitBill" {
            let destinationVC = segue.destination as! ResultViewController
            
            destinationVC.billValue = bill.billValue
            destinationVC.billTip = bill.billTip
            destinationVC.billPerson = bill.billPerson
        }
    }
    
}

