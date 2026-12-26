//
//  CityMenager.swift
//  Clima
//
//  Created by Roberto Delfino on 24/12/2026.
//

import Foundation

protocol CityMenagerDelegate {
    func didUpdateCity(_ cityMenager: CityMenager, city: CityData)
    func didFailWithError(error: Error)
}

struct CityMenager {
    let cityUrl = "https://api.geoapify.com/v1/geocode/search"

    var delegate : CityMenagerDelegate?
    func fetchCity(cityName: String) {
        // URLComponents percent-encodes the query values, so names like
        // "New York" or "São Paulo" still produce a valid URL
        var components = URLComponents(string: cityUrl)
        components?.queryItems = [
            URLQueryItem(name: "format", value: "json"),
            URLQueryItem(name: "apiKey", value: Secrets.geoapifyApiKey),
            URLQueryItem(name: "city", value: cityName)
        ]

        if let url = components?.url {
            performRequest(with: url)
        }
    }

    func performRequest(with url : URL) {
        let session = URLSession(configuration: .default)

        let task = session.dataTask(
            with: url ,
            completionHandler: { (
                data,
                response,
                error
            ) in
                if let error = error {
                    self.delegate?.didFailWithError(error: error)
                    return
                }

                if let safeData = data {
                    if let city = parseJson(safeData) {
                        self.delegate?.didUpdateCity(self, city: city)
                    }
                }
            })

        task.resume()
    }
    
    func parseJson(_ cityData : Data) -> CityData? {
        let decoder = JSONDecoder()
        
        do {
            let decodedData = try decoder.decode(CityData.self, from: cityData)
            
            return decodedData;
            
        } catch {
            self.delegate?.didFailWithError(error: error)
            return nil
        }
    }
}
