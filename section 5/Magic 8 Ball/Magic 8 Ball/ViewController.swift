//
//  ViewController.swift
//  Magic 8 Ball
//
//  Created by Roberto Delfino on 21/12/2026.
//

import UIKit

class ViewController: UIViewController {
    @IBOutlet weak var ball8Image: UIImageView!
    let ball8ImmageArray = [UIImage(imageLiteralResourceName: "ball1"), UIImage(imageLiteralResourceName: "ball2"), UIImage(imageLiteralResourceName: "ball3"), UIImage(imageLiteralResourceName: "ball4"), UIImage(imageLiteralResourceName: "ball5") ]
    
    @IBAction func askButtonPressed(_ sender: UIButton) {
        ball8Image.image = ball8ImmageArray.randomElement()
    }
    


}

