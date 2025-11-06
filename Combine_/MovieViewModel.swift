//
//  MovieViewModel.swift
//  Combine_
//
//  Created by Koushik Reddy Kambham on 11/6/25.
//


import Combine
import Observation
import Foundation

@Observable
final class MovieViewModel {
    var movies: [Movie] = []
    
    var cancellables = Set<AnyCancellable>()
    
    func fetchInitialData() {
        NetworkManager.shared
            .fetchMovies()
            .map(\.results)
            .receive(on: DispatchQueue.main)
            .replaceError(with: [])
            .sink { [weak self] movies in
                self?.movies = movies
            }
            .store(in: &cancellables)
    }
}
