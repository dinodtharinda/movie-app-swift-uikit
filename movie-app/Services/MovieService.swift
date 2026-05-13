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
    func getTrendingMovieById(id:Int) async throws -> MovieDetails
    func loadLocalMovieData() -> TrendingMovieList 
    
}


class MovieService : MovieServiceProtocol {

    private let networkManager: NetworkManagerProtocol
    private let movieDAO : MovieDAO
    let headers: HTTPHeaders = [
        .authorization(bearerToken: Constants.readAccessToken),
            .accept("application/json")
        ]
        // Inject the protocol here
    init(
        networkManager: NetworkManagerProtocol = NetworkManager(),
        movieDAO: MovieDAO
        = MovieDAO()) {
            self.networkManager = networkManager
            self.movieDAO = movieDAO
    }
    
    
    func getTrendingMovieById(id: Int) async throws -> MovieDetails {
        try await networkManager
             .fetchData(
                endpoint: Constants.getMovieById + "\(id)?language=en-US&append_to_response=credits",
                method: .get,
                parameters: nil,
                headers: headers,
                responseType: MovieDetails.self
            )
        
    }
    
    func loadLocalMovieData() ->TrendingMovieList {
        print("Start load local data")
        var movies : [TrendingMovie] = []
        
        for movie in movieDAO.getTrendingMovies() {
            print("loading local data")
            movies
                .append(
                    TrendingMovie(
                        id:  Int(movie.id!),
                        sortId: Int(movie.sortId!),
                        title: movie.title,
                        originalTitle: movie.original_title,
                        posterPath: movie.poster_path,
                        backdropPath: movie.backdrop_path,
                        voteAverage: movie.vote_average)
                )
        }
        print("local data loaded")
        let m = movies.sorted { $0.sortId! < $1.sortId! }
        let trendingMovieList = TrendingMovieList(results: m)
        return trendingMovieList
    }

    
    
    func getTrendingMovies() async throws -> TrendingMovieList {
        let trendingList = try await networkManager
             .fetchData(
                endpoint: Constants.getTrendingMoviesURL,
                method: .get,
                parameters: nil,
                headers: headers,
                responseType: TrendingMovieList.self
            )
       
        guard let list = trendingList.results, list.count > 0 else {
            return trendingList
        }
        movieDAO.clearMovieTable()
        
        for (index,movie) in list.enumerated() {
            let rowMovie = TrendingMovieTable(
                id: Int64(movie.id!),
                sortId: Int32(index),
                title: movie.title,
                originalTitle:  movie.originalTitle,
                posterPath: movie.posterPath,
                backdropPath: movie.backdropPath,
                voteAverage: movie.voteAverage
            )
            movieDAO.insertTendingMovie(movie: rowMovie)
        }
        
        try? await Task.sleep(nanoseconds: 2 * 1_000_000_000)
        print("local db fetch done!")
        
        return trendingList
    }
    
}
