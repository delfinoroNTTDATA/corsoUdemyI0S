//
//  ViewController.swift
//  EggTimer
//
//  Created by Angela Yu on 08/07/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    var player : AVAudioPlayer?
    
    let eggTimes: [String: Int] = ["Soft": 2, "Medium": 420, "Hard": 720]
    
    @IBOutlet weak var titleView: UILabel!
    @IBOutlet weak var progressBar: UIProgressView!

    var secondPassed = 0
    var totalTime = 0
    
    var timer = Timer()
    
    @IBAction func hardnessSelected(_ sender: UIButton) {
        timer.invalidate()

        let hardness = sender.currentTitle!
        totalTime = eggTimes[hardness]!
        secondPassed = 0
        progressBar.progress = 0.0
        titleView.text = hardness

        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if self.secondPassed < self.totalTime {
                self.secondPassed += 1
                self.progressBar.progress = Float(self.secondPassed) / Float(self.totalTime)
            } else {
                timer.invalidate()
                self.titleView.text = "DONE!"
                self.playSound()
            }
        }
    }
    
    func playSound() {
        guard let path = Bundle.main.path(forResource: "alarm_sound", ofType: "mp3") else {
            print("alarm_sound.mp3 not found in bundle")
            return
        }
        
        let url = URL(fileURLWithPath: path)
        
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
        } catch let error {
            print(error.localizedDescription)
        }
    }

}
