//
//  MovieRresponse.swift
//  MovieListApp
//
//  Created by Diego Carvalho on 23/04/26.
//
import Foundation

struct MovieResponse: Decodable {
    let results: [Movie]
}
