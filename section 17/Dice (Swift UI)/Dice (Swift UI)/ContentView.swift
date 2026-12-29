//
//  ContentView.swift
//  Dice (Swift UI)
//
//  Created by Roberto Delfino on 28/12/2026.
//

import SwiftUI


struct ContentView: View {
    @State var leftDiceNumber = 1
    @State var rightDiceNumber = 1
    
    var body: some View {
        ZStack{
            Image("background")
                .resizable()
                .edgesIgnoringSafeArea(.all)
            VStack {
                Image("diceeLogo")
                Spacer()
                HStack {
                    DiceView(text: "dice\(leftDiceNumber)")
                    DiceView(text: "dice\(rightDiceNumber)")
                }.padding(.horizontal)
                Spacer()
                Button(action: {
                    self.leftDiceNumber = Int.random(in: 1...6)
                    self.rightDiceNumber = Int.random(in: 1...6)
                }){
                    Text("Roll")
                        .font(.system(size: 50))
                        .fontWeight(.heavy)
                        .foregroundColor(.white)
                        .padding(.horizontal)
                }
                .background(Color.red)
                .padding()  
            }
        }
    }
}

#Preview {
    ContentView()
}
