//
//  ResultViewControlerViewController.swift
//  BMI Calculator
//
//  Created by Roberto Delfino on 23/12/2026.
//

import UIKit

class ResultViewControler: UIViewController {
    
    var bmiValue: String = "0.0"
    var bmiAdvice: String = ""
    var bmiColor: UIColor = .white
    @IBOutlet weak var backgroundColor: UIImageView!
    
    
    @IBOutlet weak var bmiResult: UILabel!
    @IBOutlet weak var adviceLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        bmiResult.text = bmiValue
        adviceLabel.text = bmiAdvice
        backgroundColor.backgroundColor = bmiColor

    }
    
    @IBAction func recalculatePressed(_ sender: UIButton) {
        dismiss(animated: true)
    }
}
