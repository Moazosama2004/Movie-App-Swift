//import Foundation
//
//class MovieProvider {
//    static let instance = MovieProvider()
//    private init (){}
//
//    let movies = [
//        Movie(title: "Inception",
//              image: "inception.jpg",
//              rating: 8.8,
//              releaseYear: 2010,
//              genre: "Sci-Fi",
//              description: "A skilled thief who steals secrets from people's minds by entering their dreams is given a final job: planting an idea into a target's subconscious. As the mission unfolds, the line between reality and dreams starts to blur."),
//
//        Movie(title: "The Dark Knight",
//              image: "dark_knight.jpg",
//              rating: 9.0,
//              releaseYear: 2008,
//              genre: "Action",
//              description: "Batman faces his greatest challenge yet as the Joker unleashes chaos in Gotham City. A battle between order and chaos forces Batman to make difficult moral choices."),
//
//        Movie(title: "Interstellar",
//              image: "interstellar.jpg",
//              rating: 8.6,
//              releaseYear: 2014,
//              genre: "Sci-Fi",
//              description: "In a dying Earth, a group of astronauts travels through a wormhole near Saturn in search of a new habitable planet, exploring time dilation and human survival beyond space."),
//
//        Movie(title: "Avengers: Endgame",
//              image: "endgame.jpg",
//              rating: 8.4,
//              releaseYear: 2019,
//              genre: "Action",
//              description: "After devastating losses caused by Thanos, the remaining Avengers assemble for a final mission to restore balance to the universe and bring back those who were lost."),
//
//        Movie(title: "The Matrix",
//              image: "matrix.jpg",
//              rating: 8.7,
//              releaseYear: 1999,
//              genre: "Sci-Fi",
//              description: "A hacker discovers that reality is a simulation controlled by machines. He joins a rebellion to free humanity and uncover the truth about the Matrix.")
//    ]
//}
//
//
//class MovieManager {
//    private let provider = MovieProvider.instance
//
//    var allMovies: [Movie] {
//        return provider.movies
//    }
//
//    var count: Int {
//        return provider.movies.count
//    }
//}
