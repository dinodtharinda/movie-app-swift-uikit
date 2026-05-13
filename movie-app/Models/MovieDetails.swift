//
//  MovieDetails.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-26.
//

import Foundation
import ObjectMapper

// MARK: - MovieDetails
struct MovieDetails: Mappable {
    
    
    var id: Int?
    var title: String?
    var originalTitle: String?
    var overview: String?
    var posterPath: String?
    var backdropPath: String?
    var releaseDate: String?
    var status: String?
    var tagline: String?
    var runtime: Int?
    var budget: Int?
    var revenue: Int?
    var popularity: Double?
    var voteAverage: Double?
    var voteCount: Int?
    var adult: Bool?
    var genres: [Genre]?
    var productionCompanies: [ProductionCompany]?
    var productionCountries: [ProductionCountry]?
    var spokenLanguages: [SpokenLanguage]?
    var credits: Credits?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        id                    <- map["id"]
        title                 <- map["title"]
        originalTitle         <- map["original_title"]
        overview              <- map["overview"]
        posterPath            <- map["poster_path"]
        backdropPath          <- map["backdrop_path"]
        releaseDate           <- map["release_date"]
        status                <- map["status"]
        tagline               <- map["tagline"]
        runtime               <- map["runtime"]
        budget                <- map["budget"]
        revenue               <- map["revenue"]
        popularity            <- map["popularity"]
        voteAverage           <- map["vote_average"]
        voteCount             <- map["vote_count"]
        adult                 <- map["adult"]
        genres                <- map["genres"]
        productionCompanies   <- map["production_companies"]
        productionCountries   <- map["production_countries"]
        spokenLanguages       <- map["spoken_languages"]
        credits               <- map["credits"]
    }
}

// MARK: - Genre
struct Genre: Mappable {
    var id: Int?
    var name: String?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        id   <- map["id"]
        name <- map["name"]
    }
}

// MARK: - ProductionCompany
struct ProductionCompany: Mappable {
    var id: Int?
    var name: String?
    var logoPath: String?
    var originCountry: String?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        id            <- map["id"]
        name          <- map["name"]
        logoPath      <- map["logo_path"]
        originCountry <- map["origin_country"]
    }
}

// MARK: - ProductionCountry
struct ProductionCountry: Mappable {
    var iso3166_1: String?
    var name: String?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        iso3166_1 <- map["iso_3166_1"]
        name      <- map["name"]
    }
}

// MARK: - SpokenLanguage
struct SpokenLanguage: Mappable {
    var englishName: String?
    var iso639_1: String?
    var name: String?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        englishName <- map["english_name"]
        iso639_1    <- map["iso_639_1"]
        name        <- map["name"]
    }
}

// MARK: - Credits
struct Credits: Mappable {
    var cast: [Cast]?
    var crew: [Crew]?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        cast <- map["cast"]
        crew <- map["crew"]
    }
}

// MARK: - Cast
struct Cast: Mappable {
    var id: Int?
    var name: String?
    var character: String?
    var profilePath: String?
    var order: Int?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
       
        id          <- map["id"]
        name        <- map["name"]
        character   <- map["character"]
        profilePath <- map["profile_path"]
        order       <- map["order"]
    }
}

// MARK: - Crew
struct Crew: Mappable {
    
    
    var id: Int?
    var name: String?
    var job: String?
    var department: String?
    var profilePath: String?

    init?(map: Map) {}

    mutating func mapping(map: Map) {
        id          <- map["id"]
        name        <- map["name"]
        job         <- map["job"]
        department  <- map["department"]
        profilePath <- map["profile_path"]
    }
}
