//
//  ContentView.swift
//  Hacker News
//
//  Created by Roberto Delfino on 29/12/2026.
//

import SwiftUI

struct ContentView: View {
    @ObservedObject var networkManager = NetworkMenager()
    
    var body: some View {
        NavigationView{
            List(self.networkManager.posts) { post in
                NavigationLink(destination: DetailView(url: post.url)) {
                    HStack {
                        Text(String(post.points))
                        Text(post.title)
                    }
                }
            }
            .navigationTitle("H4X0R NEWS")
        }
        .onAppear{
            self.networkManager.fetchData()
        }
    }
    
}

#Preview {
    ContentView()
}

