//
//  MainView-ViewModel.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import Foundation
import Combine


class MovieViewModel {
    var e: String = ""
    var tredingMovies: [TrendingMovie]! = []
    var isLoading: Bool = false
    
    var movieService : MovieServiceProtocol
    
    init(movieService: MovieServiceProtocol = MovieService()) {
        self.movieService = movieService
        tredingMovies = movieService.loadLocalMovieData().results
    }
    
    
    func getTrendingMovies ()async{
            do {
                let movies = try await movieService.getTrendingMovies()
                tredingMovies = movies.results
                print(tredingMovies.count)
                print("done!")
            }catch{
                print(error)
            }
    }
    
    func getTrendingMovieById(id:Int)async -> MovieDetails?{
        do {
            let movie = try await movieService.getTrendingMovieById(id: id )
            print("by id done")
            
            return movie
           
        }catch{
            print(error)
        }
        return nil
    }
    
}

