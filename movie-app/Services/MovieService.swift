//
//  MovieService.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import Foundation
import Alamofire

protocol MovieServiceProtocol {
    func getTrendingMovies()async throws -> TrendingMovieList
    
}


class MovieService : MovieServiceProtocol {
    
    let headers: HTTPHeaders = [
        .authorization(bearerToken: Constants.readAccessToken),
            .accept("application/json")
        ]
    func getTrendingMovies() async throws -> TrendingMovieList {
        return try await networkManager
             .fetchData(
                endpoint: Constants.getTrendingMoviesURL,
                method: .get,
                parameters: nil,
                headers: headers,
                responseType: TrendingMovieList.self
            )
    }

    private let networkManager: NetworkManagerProtocol
        
        // Inject the protocol here
    init(networkManager: NetworkManagerProtocol = NetworkManager()) {
            self.networkManager = networkManager
    }

    
}
