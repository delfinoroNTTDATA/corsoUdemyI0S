//
//  WeatherModel.swift
//  Clima
//
//  Created by Roberto Delfino on 25/12/2026.
//

import Foundation

struct WeatherModel {
    let weatherId : Int
    let temperature : Double
    let cityName : String
    
    var temperatureString : String {
        return String(format: "%.1f", temperature)
    }
    
    var weatherCondition : String {
        switch weatherId {
        case 200...232 :
            return "cloud.bolt.rain"
        case 300...321 :
            return "cloud.drizzle"
        case 500...531 :
            return "cloud.heavyrain"
        case 600...621 :
            return "cloud.snow"
        case 701...781 :
            return "cloud.fog"
        case 800 :
            return "sun.max"
        default:
            return "cloud"
        }
    }
    
}
