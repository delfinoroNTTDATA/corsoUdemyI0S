//
//  CityData.swift
//  Clima
//
//  Created by Roberto Delfino on 25/12/2026.
//

import Foundation

struct CityData : Codable {
    // Geoapify returns the matches under the "results" key when format=json
    let results: [CityResult]

}
struct CityResult: Codable {
    // Optional: some Geoapify results (e.g. regions) have no "city" field
    let city : String?
    let lon : Double
    let lat : Double
}
