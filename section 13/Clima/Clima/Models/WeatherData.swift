//
//  WeatherData.swift
//  Clima
//
//  Created by Roberto Delfino on 25/12/2026.
//

import Foundation

struct WeatherData : Codable {
    let main : Main
    let weather : [Weather]
    let name : String
}

struct Weather : Codable {
    let id : Int
}

struct Main : Codable {
    let temp : Double
}
