//
//  Question.swift
//  Quizzler
//
//  Created by Roberto Delfino on 22/12/2026.
//

import Foundation


struct Question {
    let title : String
    let answer : String
    
    init(q: String, a: String) {
        self.title = q
        self.answer = a
    }
}
