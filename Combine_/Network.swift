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
        guard let url = URL(string: "\(APIConstants.baseURL)") else {
            return Fail(error: URLError(.badURL))
                .eraseToAnyPublisher()
        }
        
        return URLSession
            .shared
            .dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: MovieResponse.self, decoder: jsonDecoder)
            .eraseToAnyPublisher()
    }
}
