//
//  TrendingMovie.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import Foundation
import ObjectMapper




class TrendingMovieList: Mappable {
    var page: Int?
    var results: [TrendingMovie]?
    var totalPages: Int?
    var totalResults: Int?

    required init?(map: Map) {}
    
    init(results: [TrendingMovie]) {
        self.results = results
    }

    func mapping(map: Map) {
        page         <- map["page"]
        results      <- map["results"]
        totalPages   <- map["total_pages"]
        totalResults <- map["total_results"]
    }
}

struct TrendingMovie: Mappable,Hashable {
    init?(map: ObjectMapper.Map) {
        
    }

    static func == (lhs: TrendingMovie, rhs: TrendingMovie) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    var id: Int?
    var sortId: Int?
    var title: String?
    var originalTitle: String?
    var overview: String?
    var posterPath: String?
    var backdropPath: String?
    var mediaType: String?
    var releaseDate: String?
    var voteAverage: Double?
    var voteCount: Int?
    var popularity: Double?
    var genreIds: [Int]?
    var adult: Bool?
    var video: Bool?
    var softcore: Bool?

    
    
    init(
     id: Int?,
     sortId: Int?,
     title: String?,
     originalTitle: String?,
     posterPath: String?,
     backdropPath: String?,
     voteAverage: Double?,) {
        self.id = id
        self.sortId = sortId
        self.title = title
        self.originalTitle = originalTitle
        self.posterPath = posterPath
        self.backdropPath = backdropPath
        self.voteAverage = voteAverage

    }

    mutating func mapping(map: Map) {
        id            <- map["id"]
        sortId        <- map["sortId"]
        title         <- map["title"]
        originalTitle <- map["original_title"]
        overview      <- map["overview"]
        posterPath    <- map["poster_path"]
        backdropPath  <- map["backdrop_path"]
        mediaType     <- map["media_type"]
        releaseDate   <- map["release_date"]
        voteAverage   <- map["vote_average"]
        voteCount     <- map["vote_count"]
        popularity    <- map["popularity"]
        genreIds      <- map["genre_ids"]
        adult         <- map["adult"]
        video         <- map["video"]
        softcore      <- map["softcore"]
    }
}
