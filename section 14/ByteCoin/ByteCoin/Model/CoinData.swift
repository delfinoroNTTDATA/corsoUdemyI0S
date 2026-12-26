//
//  CoinData.swift
//  ByteCoin
//
//  Created by Roberto Delfino on 26/12/2026.
//

import Foundation

struct CoinData: Codable{
    let rate: Double
    
    var rateString : String {
        return String(format: "%.2f", rate)
    }
}
