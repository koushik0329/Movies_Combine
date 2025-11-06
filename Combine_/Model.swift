//
//  Model.swift
//  Combine_
//
//  Created by Koushik Reddy Kambham on 11/6/25.
//

import Foundation

let jsonDecoder: JSONDecoder = {
    let decoder = JSONDecoder()
    decoder.keyDecodingStrategy = .convertFromSnakeCase
    return decoder
}()

struct Movie: Decodable {
    let id: Int
    let title: String
    let posterPath: String?
    
    var posterURL: URL? {
        posterPath.map { URL(string: "\(APIConstants.imageBaseURL)/\($0)")! }
    }
}

struct MovieResponse: Decodable {
    let results: [Movie]
}
