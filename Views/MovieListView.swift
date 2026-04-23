//
//  MovieListView.swift
//  MovieListApp
//
//  Created by Diego Carvalho on 23/04/26.
//

import SwiftUI

struct MovieListView: View {
    
    @StateObject private var viewModel = MovieListViewModel()
    
    var body: some View {
        NavigationStack {
            
            if viewModel.isLoading {
                ProgressView("Carregando...")
            }
            
            else if let error = viewModel.errorMessage {
                VStack {
                    Text(error)
                        .foregroundColor(.red)
                    
                    Button("Tentar novamente") {
                        viewModel.fetchMovies()
                    }
                }
            }
            
            else {
                List(viewModel.movies) { movie in
                    NavigationLink(destination: MovieDetailView(movie: movie)) {
                        MovieRowView(movie: movie)
                    }
                    .listRowSeparator(.hidden)
                }
                .listStyle(.plain)
            }
        }
        .navigationTitle("Filmes")
        .onAppear {
            if viewModel.movies.isEmpty {
                viewModel.fetchMovies()
            }
        }
    }
}


