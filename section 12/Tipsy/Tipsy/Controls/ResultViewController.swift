//
//  ResultViewController.swift
//  Tipsy
//
//  Created by Roberto Delfino on 24/12/2026.
//

import UIKit

class ResultViewController: UIViewController {
    var billValue = 0.0
    var billTip = 0.0
    var billPerson = 0
    
    @IBOutlet weak var totalLabel: UILabel!
    @IBOutlet weak var settingsLabel: UILabel!
    

    override func viewDidLoad() {
        super.viewDidLoad()
        let tip = String(format: "%.0f" , (billTip * 100))
        let nPerson = String(billPerson)
        
        totalLabel.text = String(format: "%.2f", billValue)
        settingsLabel.text = "Split between \(nPerson) people, with \(tip)% tip."
    }

    @IBAction func recalculetePressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
}
