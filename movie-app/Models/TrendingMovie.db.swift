//
//  TrendingMovie.db.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-28.
//

import Foundation
import GRDB

class TrendingMovieTable: Record {
    internal static var TableName: String = "TrendingMovieTable"
    override class var databaseTableName: String {
        return self.TableName
    }

    var id: Int64?
    var sortId : Int32?
    var title: String?
    var original_title: String?
    var poster_path: String?
    var backdrop_path: String?
    var vote_average: Double?

    enum CodingKeys: String, CodingKey {
        case id = "id"
        case sortId = "sortId"
        case title = "title"
        case original_title = "original_title"
        case poster_path = "poster_path"
        case backdrop_path = "backdrop_path"
        case vote_average = "vote_average"
    }

    init(
        id: Int64,
        sortId : Int32,
        title: String?,
        originalTitle: String?,
        posterPath: String?,
        backdropPath: String?,
        voteAverage: Double?
    ) {
        self.id = id
        self.sortId = sortId
        self.title =  title
        self.original_title = originalTitle
        self.poster_path = posterPath
        self.backdrop_path = backdropPath
        self.vote_average = voteAverage
        super.init()
    }

    required init(from decoder: any Decoder) throws {
        print("starting init from")
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        self.id = try container.decodeIfPresent(Int64.self, forKey: .id)
        self.sortId = try container.decodeIfPresent(Int32.self, forKey: .sortId)
        self.title = try container.decodeIfPresent(String.self, forKey: .title)
        self.original_title = try container.decodeIfPresent(String.self, forKey: .original_title)
        self.poster_path = try container.decodeIfPresent(String.self, forKey: .poster_path)
        self.backdrop_path = try container.decodeIfPresent(String.self, forKey: .backdrop_path)
        self.vote_average = try container.decodeIfPresent(Double.self, forKey: .vote_average)
        super.init()
    }

    required init(row: Row) throws {
        
        self.id = row[CodingKeys.id.rawValue]
        self.sortId = row[CodingKeys.sortId.rawValue]

        self.title = row[CodingKeys.title.rawValue]
        self.original_title = row[CodingKeys.original_title.rawValue]
        self.poster_path = row[CodingKeys.poster_path.rawValue]
        self.backdrop_path = row[CodingKeys.backdrop_path.rawValue]
        self.vote_average = row[CodingKeys.vote_average.rawValue]
        try super.init(row: row)
    }

//    func encode(to encoder: any Encoder) throws {
//        print("starting encode")
////        var container = encoder.container(keyedBy: CodingKeys.self)
////        try container.encodeIfPresent(self.id, forKey: .id)
////        try container.encodeIfPresent(self.title, forKey: .title)
////        try container
////            .encodeIfPresent(self.original_title, forKey: .original_title)
////        try container.encodeIfPresent(self.poster_path, forKey: .poster_path)
////        try container.encodeIfPresent(self.backdrop_path, forKey: .backdrop_path)
////        try container.encodeIfPresent(self.vote_average, forKey: .vote_average)
//    }
    override func encode(to container: inout PersistenceContainer) throws {
        container[CodingKeys.id.rawValue] = id
        container[CodingKeys.sortId.rawValue] = sortId
        container[CodingKeys.title.rawValue] = title
        container[CodingKeys.original_title.rawValue] = original_title
        container[CodingKeys.poster_path.rawValue] = poster_path
        container[CodingKeys.backdrop_path.rawValue] = backdrop_path
        container[CodingKeys.vote_average.rawValue] = vote_average
        
    }
    
    func toMap() -> [String: Any?] {
        return [
            CodingKeys.id.rawValue: id,
            CodingKeys.sortId.rawValue: sortId,
            CodingKeys.title.rawValue: title,
            CodingKeys.original_title.rawValue: original_title,
            CodingKeys.poster_path.rawValue: poster_path,
            CodingKeys.backdrop_path.rawValue: backdrop_path,
            CodingKeys.vote_average.rawValue: vote_average
        ]
    }
}
