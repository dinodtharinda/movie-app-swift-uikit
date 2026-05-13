//
//  MovieDAO.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-28.
//

import Foundation
import GRDB


class MovieDAO {
    func insertTendingMovie(movie:TrendingMovieTable){
        DispatchQueue.global(qos: .userInteractive).async{
            do {
                try dbQueue.inTransaction{ db in
                    let isExsist = try movie.exists(db)
                    
                    if isExsist {
                        try movie.update(db)
                    } else {
                        try movie.insert(db)
                    }
                    return .commit
                }
            } catch {
                print(error.localizedDescription)
            }
        }
    }
    
    func clearMovieTable(){
        do {
            try dbQueue.write { db in
                try TrendingMovieTable.deleteAll(db)
            }
        } catch {
            print(error.localizedDescription)
        }
    }
    
    
    func getTrendingMovies() -> [TrendingMovieTable] {
        do {
            // GRDB .read is synchronous by default on the current thread
            return try dbQueue.read { db in
                try TrendingMovieTable.fetchAll(db)
            }
        } catch {
            print("Database error: \(error)")
            return []
        }
    }
}
