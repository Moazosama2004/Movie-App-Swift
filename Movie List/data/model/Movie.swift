import Foundation

//struct Movie {
//    let title : String
//    let image : String
//    let rating : Float
//    let releaseYear : Int
//    let genre : String
//    let description : String?
//}


struct Movie: Codable {
    let id: String
    let title: String
    let year: String
    let released: String?
    let runtime: String?
    let genre: String?
    let director: String?
    let writer: String?
    let actors: String?
    let plot: String?
    let language: String?
    let poster: String?
    let imdbRating: String?
}
