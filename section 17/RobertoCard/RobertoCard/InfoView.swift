//
//  InfoView.swift
//  RobertoCard
//
//  Created by Roberto Delfino on 27/12/2026.
//

import SwiftUI

struct InfoView : View {
    let text: String
    let immageName: String
    var body: some View {
        RoundedRectangle(cornerRadius: 25)
            .fill(Color.white)
            .frame(height: 50)
            .overlay {
                HStack {
                    Image(systemName: immageName).foregroundColor(.green)
                    Text(text)
                }
            }
            .padding()
    }
    
}

#Preview(traits: .sizeThatFitsLayout) {
    InfoView(text: "Hello", immageName: "phone.fill")
}
