//
//  MovieRollView.swift
//  MovieListApp
//
//  Created by Diego Carvalho on 23/04/26.
//

import SwiftUI

struct MovieRowView: View {
    
    let movie: Movie
    
    var body: some View {
        HStack(spacing: 16) {
            
            AsyncImage(url: movie.fullPosterURL) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 80, height: 120)
            .cornerRadius(8)
            
            VStack(alignment: .leading, spacing: 8) {
                Text(movie.title)
                    .font(.headline)
                
                Text(movie.overview)
                    .font(.subheadline)
                    .lineLimit(3)
                    .foregroundColor(.gray)
            }
        }
    }
}
