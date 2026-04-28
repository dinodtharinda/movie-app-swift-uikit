//
//  TrendingMovie.db.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-28.
//

import Foundation
import GRDB

class TrendingMovieTable:Record, Codable {
    internal static var TableName : String = "TrendingMovie"
    override class var databaseTableName: String{
        return self.TableName
    }
    
    var id: Int?
    var title: String?
    var originalTitle: String?
    var posterPath: String?
    var backdropPath: String?
    var voteAverage: Double?
    
    
    enum  CodingKeys: String, CodingKey  {
        case id = "id"
        case title = "title"
        case original_title = "original_title"
        case poster_path = "poster_path"
        case backdrop_path = "backdrop_path"
        case vote_average = "vote_average"
    }
    
    required init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try container.decodeIfPresent(Int.self, forKey: .id)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.originalTitle = try container
            .decodeIfPresent(String.self, forKey: .original_title)
        self.posterPath = try container
            .decodeIfPresent(String.self, forKey: .poster_path)
        self.backdropPath = try container
            .decodeIfPresent(String.self, forKey: .backdrop_path)
        self.voteAverage = try container
            .decodeIfPresent(Double.self, forKey: .vote_average)
        super.init()
    }
    
    required init(row: Row) throws {
        self.id = row[CodingKeys.id.rawValue]
        self.title = row[CodingKeys.title.rawValue]
        self.originalTitle = row[CodingKeys.original_title.rawValue]
        self.posterPath = row[CodingKeys.poster_path.rawValue]
        self.backdropPath = row[CodingKeys.backdrop_path.rawValue]
        self.voteAverage = row[CodingKeys.vote_average.rawValue]
        try super.init(row: row)
    }
    
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(self.id, forKey: .id)
        try container.encodeIfPresent(self.title, forKey: .title)
        try container
            .encodeIfPresent(self.originalTitle, forKey: .original_title)
        try container.encodeIfPresent(self.posterPath, forKey: .poster_path)
        try container.encodeIfPresent(self.backdropPath, forKey: .backdrop_path)
        try container.encodeIfPresent(self.voteAverage, forKey: .vote_average)
    }
}
