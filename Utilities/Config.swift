//
//  Config.swift
//  MovieListApp
//
//  Created by Diego Carvalho on 23/04/26.
//

import Foundation

enum Config {
    static var apiKey: String {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "TMDB_API_KEY") as? String else {
            fatalError("API Key não encontrada")
        }
        return key
    }
}
