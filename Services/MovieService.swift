//
//  MovieService.swift
//  MovieListApp
//
//  Created by Diego Carvalho on 23/04/26.
//

import Foundation

class MovieService {
    
    private let apiKey = Config.apiKey
    private let baseURL = "https://api.themoviedb.org/3"
    
    func fetchPopularMovies(completion: @escaping (Result<[Movie], Error>) -> Void) {
        
        let urlString = "\(baseURL)/movie/popular?api_key=\(apiKey)&language=pt-BR&page=1"
        
        guard let url = URL(string: urlString) else { return }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            
            do {
                let decodedResponse = try JSONDecoder().decode(MovieResponse.self, from: data)
                DispatchQueue.main.async {
                    completion(.success(decodedResponse.results))
                }
            } catch {
                completion(.failure(error))
            }
            
        }.resume()
    }
}
