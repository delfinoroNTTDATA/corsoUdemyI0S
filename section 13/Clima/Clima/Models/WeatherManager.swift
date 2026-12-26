//
//  WeatherManager.swift
//  Clima
//
//  Created by Roberto Delfino on 24/12/2026.
//

import Foundation

// MARK: - Declaration WeatherManagerDelegate
protocol WeatherManagerDelegate {
    func didUpdateWeather(_ weatherMangaer: WeatherManager , weather: WeatherModel)
    func didFailWithError(error: Error)
}

// MARK: - Declaration WeatherManger
struct WeatherManager {
    let weatherUrl = "https://api.openweathermap.org/data/2.5/weather?appid=\(Secrets.openWeatherApiKey)&units=metric"

    var delegate : WeatherManagerDelegate?

    // MARK: - Fetch data from city
    func fetchData(lat : Double , log : Double , cityName : String) {
        let urlString = "\(weatherUrl)&lat=" + String(format: "%.2f", lat)  + "&lon=" + String(format: "%.2f", log)

        performRequest(with: urlString, cityName)
    }
    func performRequest( with urlString: String, _ cityName: String) {
        
        if let url = URL(string: urlString) {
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
                        if let weather = parseJson(safeData, cityName) {
                            self.delegate?.didUpdateWeather(self , weather: weather)
                        }
                    }
                })
            
            task.resume()
        }
    }
    
    func parseJson(_ weatherData : Data,  _ cityName: String) -> WeatherModel? {
        let decoder = JSONDecoder()
        
        do {
            let decodedData = try decoder.decode(WeatherData.self, from: weatherData)
            
            // Avoid crashing if the API ever returns an empty "weather" array
            guard let weatherId = decodedData.weather.first?.id else {
                return nil
            }
            let temp = decodedData.main.temp
            
            let weather = WeatherModel(weatherId: weatherId, temperature: temp, cityName: cityName)
            return weather
        } catch {
            self.delegate?.didFailWithError(error: error)
            return nil
        }
    }
    
    // MARK: - Fetch data from lat e lon
    
    func fetchData(lat: Double, log: Double) {
        let urlString = "\(weatherUrl)&lat=" + String(format: "%.2f", lat)  + "&lon=" + String(format: "%.2f", log)
        
        performRequest(with: urlString)
    }
    
    func performRequest( with urlString: String) {
        
        if let url = URL(string: urlString) {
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
                        if let weather = self.parseJson(safeData) {
                            self.delegate?.didUpdateWeather(self , weather: weather)
                        }
                    }
                })
            
            task.resume()
        }
    }

    func parseJson(_ weatherData : Data) -> WeatherModel? {
        let decoder = JSONDecoder()

        do {
            let decodedData = try decoder.decode(WeatherData.self, from: weatherData)

            // Avoid crashing if the API ever returns an empty "weather" array
            guard let weatherId = decodedData.weather.first?.id else {
                return nil
            }
            let temp = decodedData.main.temp
            let cityName = decodedData.name

            let weather = WeatherModel(weatherId: weatherId, temperature: temp, cityName: cityName)
            return weather
        } catch {
            self.delegate?.didFailWithError(error: error)
            return nil
        }
    }
}
