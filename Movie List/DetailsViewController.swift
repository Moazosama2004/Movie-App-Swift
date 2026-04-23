import UIKit
import Kingfisher
import Floaty

class DetailsViewController: UIViewController {
    @IBOutlet weak var movieImageView: UIImageView!
    
    @IBOutlet weak var movieRating: UILabel!
    @IBOutlet weak var movieGenre: UILabel!
    @IBOutlet weak var movieTitle: UILabel!
    
    @IBOutlet weak var floaty: Floaty!
    @IBOutlet weak var descriptionTextView: UITextView!
    var movie : Movie?
    
    override func viewDidLoad() {
           super.viewDidLoad()

           guard let movie = movie else { return }

           if let poster = movie.poster, let url = URL(string: poster) {
               movieImageView.kf.setImage(
                   with: url,
                   placeholder: UIImage(named: "placeholder"),
                   options: [.transition(.fade(0.3))]
               )
           } else {
               movieImageView.image = UIImage(named: "placeholder")
           }

           movieRating.text = movie.imdbRating
           movieGenre.text = movie.genre
           movieTitle.text = movie.title
           descriptionTextView.text = movie.plot

           floaty.addItem("Add to Favourite", icon: UIImage(systemName: "heart.fill")) { item in
               
               // save image locally
               let fileName = "\(movie.id).jpg"
               
               if let image = self.movieImageView.image {
                   let savedFileName = ImageHelper.saveImageToDocuments(image: image, fileName: fileName)
                   
                   if let savedFileName = savedFileName {
                       
                       let fav = FavouriteMovie(
                           id: movie.id,
                           title: movie.title,
                           imagePath: savedFileName
                       )

                       SQLiteManager.shared.insertFavourite(movie: fav)

                       let alert = UIAlertController(title: "Saved", message: "Movie added to favourites", preferredStyle: .alert)
                       alert.addAction(UIAlertAction(title: "OK", style: .default))
                       self.present(alert, animated: true)

                   } else {
                       print("Failed to save image")
                   }
               }
               
               self.floaty.close()
           }

           self.view.addSubview(floaty)
       }
}
