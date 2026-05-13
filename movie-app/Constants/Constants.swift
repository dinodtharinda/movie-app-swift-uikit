//
//  Constants.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//

import Foundation


class Constants {
    
    static let baseUrl: String  = "https://api.themoviedb.org"
    static let imagePathURL: String = "https://image.tmdb.org/t/p/"
    static let readAccessToken: String = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIzZTA2ZjY2NjdmOWNmOTgzNTRjNDIwOWZjMWQ5YzM3YSIsIm5iZiI6MTY3Njk4ODkxNS43MzIsInN1YiI6IjYzZjRkMWYzMTUzNzZjMDBiMWYwMzc3OCIsInNjb3BlcyI6WyJhcGlfcmVhZCJdLCJ2ZXJzaW9uIjoxfQ.z87ik10KFlf1wgNFKdT1k8zaFjDYk_KFCLLezjzhKCE"
    static let apiKey = "3e06f6667f9cf98354c4209fc1d9c37a"
    
    
    
    
    static let getTrendingMoviesURL = "/3/trending/movie/day?language=en-US"
    static let getMovieById = "/3/movie/"
}
