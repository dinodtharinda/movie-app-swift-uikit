//
//  Database.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-28.
//

import Foundation
import GRDB
import UIKit

var dbQueue: DatabaseQueue!

func setupDatabase(_ application: UIApplication) throws {
    let documentPath = NSSearchPathForDirectoriesInDomains(
        .documentDirectory,
        .userDomainMask,
        true
    ).first! as NSString
    
    let databasePath = documentPath.appendingPathComponent("db.sqlite")
    
    dbQueue = try DatabaseQueue(path: databasePath)
    var migrator = DatabaseMigrator()
    print("Migration: ",migrator.migrations)
    
    migrator.registerMigration("MigrationV1") { (db) in
        print("migrating start!")
        do {
            try db.create(table: MovieTable.tableName) {
                t in
                t.primaryKey (MovieTable.CodingKeys.id.rawValue, .integer)
                
                t.column(MovieTable.CodingKeys.title.rawValue, .text)
                t.column(MovieTable.CodingKeys.overview.rawValue,.text)
                t.column(MovieTable.CodingKeys.poster_path.rawValue,.text)
                t.column(MovieTable.CodingKeys.release.rawValue,.text)
                t.column(MovieTable.CodingKeys.status.rawValue,.text)
                t.column(MovieTable.CodingKeys.vote_avarage.rawValue,.text)
                
            }
            
            try db.create(table: TrendingMovieTable.TableName) {
                t in
                t.primaryKey(TrendingMovieTable.CodingKeys.id.rawValue,.integer)
                t.column (TrendingMovieTable.CodingKeys.sortId.rawValue, .integer)
                t.column(TrendingMovieTable.CodingKeys.title.rawValue)
                t.column(TrendingMovieTable.CodingKeys.original_title.rawValue,.text)
                t.column(TrendingMovieTable.CodingKeys.poster_path.rawValue,.text)
                t.column(TrendingMovieTable.CodingKeys.backdrop_path.rawValue,.text)
                t.column(TrendingMovieTable.CodingKeys.vote_average.rawValue,.text)
            }
        } catch {
            print("Migration: ", error.localizedDescription)
            throw error
        }
        print("db tables created")
        
    }
    
    try migrator.migrate(dbQueue)
    
}
