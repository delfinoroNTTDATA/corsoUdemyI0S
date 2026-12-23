//
//  Sotry.swift
//  Destini-iOS13
//
//  Created by Angela Yu on 08/08/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import Foundation

struct Story {
    let title : String
    let choiceOne : String
    let choiceTwo : String
    let destinationOne : Int
    let destinationTwo : Int
    
    init(title: String, choice1: String, choice1Destination: Int, choice2: String, choice2Destination: Int) {
        self.title = title
        self.choiceOne = choice1
        self.choiceTwo = choice2
        self.destinationOne = choice1Destination
        self.destinationTwo = choice2Destination
    }
    
    
}
