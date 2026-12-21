//
//  ViewController.swift
//  Xylophone
//
//  Created by Angela Yu on 28/06/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import UIKit
import AVFoundation

class ViewController: UIViewController {
    var player : AVAudioPlayer?

    override func viewDidLoad() {
        super.viewDidLoad()

        Task {
            do {
                let session = AVAudioSession.sharedInstance()
                try session.setCategory(.playback)
                _ = try await session.activate()
            } catch {
                print(error.localizedDescription)
            }
        }
    }

    @IBAction func keyPressed(_ sender: UIButton) {
        sender.alpha = 0.5;
        
        Timer.scheduledTimer(withTimeInterval: 0.2, repeats: false) { [weak self] _ in
            sender.alpha = 1.0
        }
        
        playSound(title: sender.currentTitle!)
    }
    
    func playSound(title: String) {
        guard let path = Bundle.main.path(forResource: title, ofType:"wav") else {
            return }
        let url = URL(fileURLWithPath: path)

        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.play()
            
        } catch let error {
            print(error.localizedDescription)
        }
    }
}

