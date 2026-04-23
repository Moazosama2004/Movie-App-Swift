//
//  ApiResponse.swift
//  Movie List
//
//  Created by Moaz on 22/04/2026.
//

import Foundation

struct ApiResponse: Codable {
    let movies: [Movie]
    
    enum CodingKeys : String , CodingKey {
        case movies = "data"
    }
}
