//
//  DetailView.swift
//  Hacker News
//
//  Created by Roberto Delfino on 29/12/2026.
//

import SwiftUI
import WebKit

struct DetailView: View {
    let url : String?
    
    var body: some View {
        // WebView takes a URL?, so turn the String into a URL first
        WebView(url: url.flatMap { URL(string: $0) })
    }
}

#Preview {
    DetailView(url: "https://www.google.com")
}
