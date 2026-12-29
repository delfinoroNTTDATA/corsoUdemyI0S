//
//  NetworkMenager.swift
//  Hacker News
//
//  Created by Roberto Delfino on 29/12/2026.
//

import Foundation
import Combine // provides ObservableObject

class NetworkMenager : ObservableObject{
    @Published var posts = [Post]()
    
    func fetchData() {
        if let url = URL(string: "https://hn.algolia.com/api/v1/search?tags=front_page"){
            let session = URLSession(configuration: .default)
            
            let task = session.dataTask(with: url) { (data, response, error) in
                if error == nil {
                    let decoder = JSONDecoder();
                    if let safeData = data {
                        do {
                            let results = try decoder.decode(Result.self, from: safeData)
                            DispatchQueue.main.async{
                                self.posts = results.hits
                            }
                        }catch {
                            print(error)
                        }
                    }
                    
                }
            }
            task.resume()
        }
    }
}
