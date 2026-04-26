//
//  SQLiteManager.swift
//  Movie List
//
//  Created by Moaz on 23/04/2026.
//

import Foundation
import SQLite3

class SQLiteManager {
    
    static let shared = SQLiteManager()
    
    private var db: OpaquePointer?
    
    private init() {
        openDatabase()
        createTable()
    }
    
    private func openDatabase() {
        let fileURL = try! FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)
            .first!
            .appendingPathComponent("FavouriteMovies.sqlite")
        
        if sqlite3_open(fileURL.path, &db) != SQLITE_OK {
            print("❌ Error opening database")
        } else {
            print("Database opened successfully")
        }
    }
    
    private func createTable() {
        let query = """
        CREATE TABLE IF NOT EXISTS favourites (
            id TEXT PRIMARY KEY,
            title TEXT,
            imagePath TEXT
        );
        """
        
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            if sqlite3_step(statement) == SQLITE_DONE {
                print("Table created")
            }
        } else {
            print("Failed to create table")
        }
        
        sqlite3_finalize(statement)
    }
    
    
    func insertFavourite(movie: FavouriteMovie) {
        let query = "INSERT OR REPLACE INTO favourites (id, title, imagePath) VALUES (?, ?, ?);"
        
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(statement, 1, (movie.id as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 2, (movie.title as NSString).utf8String, -1, nil)
            sqlite3_bind_text(statement, 3, (movie.imagePath as NSString).utf8String, -1, nil)
            
            if sqlite3_step(statement) == SQLITE_DONE {
                print("Favourite inserted")
            } else {
                print("Failed to insert favourite")
                
            }
        }
        
        sqlite3_finalize(statement)
    }
    
    
    func fetchFavourites() -> [FavouriteMovie] {
        var movies: [FavouriteMovie] = []
        
        let query = "SELECT * FROM favourites;"
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            while sqlite3_step(statement) == SQLITE_ROW {
                
                let id = String(cString: sqlite3_column_text(statement, 0))
                let title = String(cString: sqlite3_column_text(statement, 1))
                let imagePath = String(cString: sqlite3_column_text(statement, 2))
                
                let movie = FavouriteMovie(id: id, title: title, imagePath: imagePath)
                movies.append(movie)
            }
        }
        
        sqlite3_finalize(statement)
        return movies
    }
    
    
    func deleteFavourite(id: String) {
        let query = "DELETE FROM favourites WHERE id = ?;"
        var statement: OpaquePointer?
        
        if sqlite3_prepare_v2(db, query, -1, &statement, nil) == SQLITE_OK {
            
            sqlite3_bind_text(statement, 1, (id as NSString).utf8String, -1, nil)
            
            if sqlite3_step(statement) == SQLITE_DONE {
                print("Favourite deleted")
            }
        }
        
        sqlite3_finalize(statement)
    }
}
