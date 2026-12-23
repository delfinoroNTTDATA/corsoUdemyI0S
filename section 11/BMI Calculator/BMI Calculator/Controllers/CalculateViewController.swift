//
//  ViewController.swift
//  BMI Calculator
//
//  Created by Angela Yu on 21/08/2019.
//  Copyright © 2019 Angela Yu. All rights reserved.
//

import UIKit

class CalculateViewController: UIViewController {
    @IBOutlet weak var heightValue: UILabel!
    @IBOutlet weak var weightValue: UILabel!
    @IBOutlet weak var heightSlider: UISlider!
    @IBOutlet weak var weightSlider: UISlider!
    
    var calculatedBrain = CalculateBrain()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
    }

    @IBAction func changeHight(_ sender: UISlider) {
        heightValue.text = String(format: "%.2f" , sender.value) + "m"
    }
    
    @IBAction func changeWeight(_ sender: UISlider) {
        weightValue.text = String(format: "%.0f", sender.value) + "kg"
    }
    
    @IBAction func calucateBMI(_ sender: UIButton) {
        
        let height = heightSlider.value;
        let weight = weightSlider.value;
        
        calculatedBrain.calculateBMI(height: height, weight: weight )
        
        self.performSegue(withIdentifier: "goToResult", sender: self)
        
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "goToResult" {
            let destinationVC = segue.destination as! ResultViewControler
            
            destinationVC.bmiValue = calculatedBrain.getBMI()
            destinationVC.bmiAdvice = calculatedBrain.getAdvice()
            destinationVC.bmiColor = calculatedBrain.getColor()
            
            
        }
    }
}

