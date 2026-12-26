//
//  CoinManager.swift
//  ByteCoin
//
//  Created by Angela Yu on 11/09/2019.
//  Copyright © 2019 The App Brewery. All rights reserved.
//

import Foundation

// MARK: - Decleration CoinManagerDelegate
protocol CoinManagerDelegate {
    func didUpdateCoinValue(_ coinManager: CoinManager , coin: CoinData)
    func didFailWithError(error: Error)
}

struct CoinManager {
    
    let baseURL = "https://rest.coinapi.io/v1/exchangerate/BTC"
    let apiKey = "abk_2a2843ec6ed24474a09719eff615e0d552bc96d6"
    
    let currencyArray = ["AUD", "BRL","CAD","CNY","EUR","GBP","HKD","IDR","ILS","INR","JPY","MXN","NOK","NZD","PLN","RON","RUB","SEK","SGD","USD","ZAR"]
    
    var delegate : CoinManagerDelegate?
    
    func getCoinPrice(for currency: String) {
        let urlString = "\(baseURL)/\(currency)?apikey=\(apiKey)"
        
        performRequest(with: urlString)
    }
    
    func performRequest(with urlString : String) {
        if let url = URL(string: urlString) {
            let session = URLSession(configuration: .default)
            
            let task = session.dataTask(with: url , completionHandler: {(
                data,
                response,
                error
            ) in
                if let error = error {
                    self.delegate?.didFailWithError(error: error)
                }
                
                if let safeData = data {
                    if let coin = parseJson(safeData) {
                        self.delegate?.didUpdateCoinValue(self, coin: coin)
                    }
                }
            })
            
            task.resume()
            
        }
    }
    
    func parseJson(_ coinData : Data) -> CoinData? {
        let decoder = JSONDecoder()
        
        do {
            let decodedData = try decoder.decode(CoinData.self, from: coinData)
            
            return decodedData
        }catch {
            self.delegate?.didFailWithError(error: error)
            return nil
        }
        
    }
}
