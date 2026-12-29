//
//  DiceView.swift
//  Dice (Swift UI)
//
//  Created by Roberto Delfino on 28/12/2026.
//

import SwiftUI

struct DiceView: View {
    let text : String
    var body: some View {
        Image(text)
            .resizable()
            .aspectRatio(1, contentMode: .fit)
            .padding()
    }
}

#Preview (traits: .sizeThatFitsLayout){
    DiceView(text: "dice1")
}
