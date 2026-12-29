//
//  PostData.swift
//  Hacker News
//
//  Created by Roberto Delfino on 29/12/2026.
//

import Foundation

struct Result : Decodable {
    let hits: [Post]
}

struct Post: Decodable, Identifiable {
    var id: String {
        return objectID
    }
    let objectID : String
    let points: Int
    let title: String
    let url: String?
    
}
