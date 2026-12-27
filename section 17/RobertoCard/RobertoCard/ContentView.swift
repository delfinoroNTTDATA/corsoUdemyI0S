//
//  ContentView.swift
//  RobertoCard
//
//  Created by Roberto Delfino on 27/12/2026.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        ZStack{
            Color(red: 0.086, green: 0.627, blue: 0.522)
                .edgesIgnoringSafeArea(.all)
            VStack {
                Image("roberto")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 150 , height: 150)
                    .clipShape(.circle)
                    .overlay {
                        Circle().stroke(Color.white, lineWidth: 5)
                    }
                Text("Roberto Delfino")
                    .font(Font.custom("Pacifico-Regular", size: 40))
                    .bold()
                    .foregroundColor(.white)
                Text("Full Developer")
                    .foregroundColor(.white)
                    .font(.system(size: 25))
                Divider()
                InfoView(text: "+393318577225", immageName: "phone.fill")
                InfoView(text: "robertodelfy98@gmail.com", immageName: "envelope.fill")
            }
        }
    }
}
#Preview {
    ContentView()
}
