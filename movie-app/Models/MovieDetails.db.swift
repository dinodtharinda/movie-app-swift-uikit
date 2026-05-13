//
//  MovieDetails>db.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-28.
//

import Foundation
import GRDB

class MovieTable: Record, Codable {

    internal static var tableName : String = "Movies"
    override class var databaseTableName: String{
        return self.tableName
    }
    
    var id: Int64
    var title: String?
    var overview: String?
    var poster_path: String?
    var release: String?
    var status: String?
    var vote_avarage: Double?
//    var credits: CreditsTable?
//    var languages: [LanguageTable]?
//    var genres: [GenreTable]?
    
    
    enum CodingKeys: String, CodingKey {
        case id = "id"
        case title = "title"
        case overview = "overview"
        case poster_path = "poster_path"
        case release = "release"
        case status = "status"
        case vote_avarage = "vote_avarage"
//        case credits = "credits"
//        case languages = "languages"
//        case genres = "genres"
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decode(Int64.self, forKey: .id)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.overview = try container
            .decodeIfPresent(String.self, forKey: .overview)
        self.poster_path = try container
            .decodeIfPresent(String.self, forKey: .poster_path)
        self.release = try container
            .decodeIfPresent(String.self, forKey: .release)
        self.status = try container
            .decodeIfPresent(String.self, forKey: .status)
        self.vote_avarage = try container
            .decodeIfPresent(Double.self, forKey: .vote_avarage)
//        self.credits = try container
//            .decodeIfPresent(CreditsTable.self, forKey: .credits)
//        self.languages = try container
//            .decodeIfPresent([LanguageTable].self, forKey: .languages)
//        self.genres = try container.decodeIfPresent([GenreTable].self, forKey: .genres)
        super.init()
    }

    required init(row: Row) throws {
        self.id = row[CodingKeys.id.rawValue]
        self.title = row[CodingKeys.title.rawValue]
        self.overview = row[CodingKeys.overview.rawValue]
        self.poster_path = row[CodingKeys.poster_path.rawValue]
        //self.credits = row[CodingKeys.credits.rawValue]
        //self.genres = row[CodingKeys.genres.rawValue]
        //self.languages = row[CodingKeys.languages.rawValue]
        
        try super.init(row: row)
    }
    
    override func encode(to container: inout PersistenceContainer) throws {
        container[CodingKeys.id.rawValue] = id
        container[CodingKeys.title.rawValue] = title
        container[CodingKeys.overview.rawValue] = overview
        container[CodingKeys.poster_path.rawValue] = poster_path
        //container[CodingKeys.credits.rawValue] = credits
        //container[CodingKeys.genres.rawValue] = genres
        //container[CodingKeys.languages.rawValue] = languages
    }
    
}

class CreditsTable:Record, Codable, DatabaseValueConvertible {

    required init(row: Row) throws {
        fatalError("init(row:) has not been implemented")
    }

    
    var casts : [CastsTable]
    var crews : [CrewsTable]
}

class LanguageTable:Record, Codable , DatabaseValueConvertible{
    var englishName: String?
    var iso639_1: String?
    var name: String?
}

class CrewsTable:Record, Codable {
    var id: Int?
    var name: String?
    var job: String?
    var department: String?
    var profilePath: String?

}

class GenreTable: Record, Codable,DatabaseValueConvertible {
    var id: Int?
    var name: String?
}
class  CastsTable:  Codable {
    var id: Int?
    var name: String?
    var character: String?
    var profilePath: String?
    var order: Int?
}




