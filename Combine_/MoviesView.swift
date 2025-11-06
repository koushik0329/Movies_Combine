//
//  MoviesView.swift
//  Combine_
//
//  Created by Koushik Reddy Kambham on 11/6/25.
//

import SwiftUI

struct MoviesView: View {
    var viewModel = MovieViewModel()
    
    var body: some View {
        NavigationStack{
            List(viewModel.movies, id: \.id) { movie in
                HStack {
                    AsyncImage(url: movie.posterURL) { poster in
                        poster
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 100)
                    } placeholder: {
                        ProgressView()
                            .frame(width: 100)
                    }
                    
                    Text(movie.title)
                        .font(.headline)
                }
            }
            .navigationTitle("Movies")
            .onAppear {
                viewModel.fetchInitialData()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        MoviesView()
    }
}
