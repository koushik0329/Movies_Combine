//
//  Network.swift
//  Combine_
//
//  Created by Koushik Reddy Kambham on 11/6/25.
//

import Combine
import Foundation

class NetworkManager {
    
    static let shared = NetworkManager()
    
    private init() {}
    
    func fetchMovies() -> some Publisher<MovieResponse, Error> {
        let url = URL(string: "\(APIConstants.baseURL)")!
        
        return URLSession
            .shared
            .dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: MovieResponse.self, decoder: jsonDecoder)
    }
}
