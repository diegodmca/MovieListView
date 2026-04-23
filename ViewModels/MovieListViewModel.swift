//
//  MovieListViewModel.swift
//  MovieListApp
//
//  Created by Diego Carvalho on 23/04/26.
//

import Foundation

class MovieListViewModel: ObservableObject {
    
    @Published var movies: [Movie] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    private let service = MovieService()
    
    func fetchMovies() {
        isLoading = true
        errorMessage = nil
        
        service.fetchPopularMovies { [weak self] result in
            guard let self = self else { return }
            
            self.isLoading = false
            
            switch result {
            case .success(let movies):
                self.movies = movies
            case .failure(let error):
                self.errorMessage = "Erro ao carregar filmes."
                print(error)
            }
        }
    }
}

