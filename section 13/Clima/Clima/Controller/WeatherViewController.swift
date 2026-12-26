//
//  ViewController.swift
//  Clima
//
//  Created by Angela Yu on 01/09/2019.
//  Copyright © 2019 App Brewery. All rights reserved.
//

import UIKit
import CoreLocation

class WeatherViewController: UIViewController {
    
    @IBOutlet weak var conditionImageView: UIImageView!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var cityLabel: UILabel!
    @IBOutlet weak var searchInput: UITextField!

    
    var cityMenager = CityMenager()
    var weatherMenager = WeatherManager()
    let locationManager = CLLocationManager()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        locationManager.delegate = self
        
        locationManager.requestWhenInUseAuthorization()
        
        weatherMenager.delegate = self
        cityMenager.delegate = self
        searchInput.delegate = self
    }
    
    @IBAction func currentPositinPreased(_ sender: UIButton) {
        locationManager.requestLocation()
    }
    
    @IBAction func searchPressed(_ sender: UIButton) {
        searchInput.endEditing(true)
        
    }
}

// MARK: - UITextViewControl

extension WeatherViewController : UITextFieldDelegate {
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        searchInput.endEditing(true)
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        if textField.text != "" {
            return true
        } else {
            textField.placeholder = "Type something"
            return false
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        // endEditing(true) forces the field to close even when it is empty,
        // so skip the search in that case
        if let cityName = searchInput.text, !cityName.isEmpty {
            cityMenager.fetchCity(cityName: cityName)
        }
        
        searchInput.text = ""
    }
    
    
}
// MARK: - WeatherManegerDelegate
extension WeatherViewController : WeatherManagerDelegate {
    func didUpdateWeather(_ weatherMangaer: WeatherManager , weather: WeatherModel) {
        DispatchQueue.main.async{
            self.cityLabel.text = weather.cityName;
            self.temperatureLabel.text = weather.temperatureString
            self.conditionImageView.image = UIImage(systemName: weather.weatherCondition)
        }
    }
    
    func didFailWithError(error : Error) {
        print(error)
    }
}

// MARK: - CityManagerDelegate
extension WeatherViewController : CityMenagerDelegate {
    func didUpdateCity(_ cityMenager: CityMenager, city: CityData) {
        // Use the first match; if the search found nothing, there is nothing to fetch
        guard let firstResult = city.results.first else {
            searchInput.text = "No city found"
            return
        }
        weatherMenager.fetchData(
            lat: firstResult.lat,
            log: firstResult.lon,
            cityName: firstResult.city ?? "Unknown"
        )
    }
}

// MARK: - Location Manager

extension WeatherViewController : CLLocationManagerDelegate {
    
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.requestLocation()
        default:
            break
        }
    }
    
    func locationManager(_ manager: CLLocationManager , didUpdateLocations locations: [CLLocation]){
        if let location = locations.last {
            manager.stopUpdatingLocation()
            let lat = location.coordinate.latitude
            let lon = location.coordinate.longitude
            
            weatherMenager.fetchData(lat: lat, log: lon)
        }
        
    }
    
    func locationManager(_ manager: CLLocationManager , didFailWithError error: Error) {
        print(error)
    }
}
