import UIKit
//import Photos

class AddViewController: UIViewController , UIImagePickerControllerDelegate , UINavigationControllerDelegate{
    
    @IBOutlet weak var movieTitleTextField: UITextField!
    @IBOutlet weak var releaseYearDatePicker: UIDatePicker!
    @IBOutlet weak var movieRatingSlider: UISlider!
    @IBOutlet weak var movieImageView: UIImageView!
    
    var  imgPicker : UIImagePickerController!
    
    var movie : Movie?
    var delegate : CRUDProtocol?
    
    @IBOutlet weak var selectGenreButton: UIButton!
    let genericDescription = "This movie explores a compelling story filled with emotions, challenges, and unforgettable moments. It takes the audience on a journey through dramatic events, engaging characters, and powerful storytelling."
    let images = [
              "inception.jpg",
              "dark_knight.jpg",
              "interstellar.jpg",
              "endgame.jpg",
              "matrix.jpg",
             ]
    var image : String?
    var genre : String?
    
    override func viewDidLoad() {
        imgPicker = UIImagePickerController()
        imgPicker.delegate = self
    }

    
//    @IBAction func uploadImageButtonPressed(_ sender: Any) {
//        if image == nil {
//            image = images.randomElement()
//            movieImageView.image = UIImage(named: image ?? "")
//        }
//    }
    
    @IBAction func cancelMovieAddationButton(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    @IBAction func optionSelection(_sender: UIAction) {
        self.genre = _sender.title
        self.selectGenreButton.setTitle(_sender.title, for: .normal)
    }
 
    @IBAction func uploadImageButtonPressed(_ sender: Any) {
        if UIImagePickerController.isSourceTypeAvailable(.photoLibrary) {
            imgPicker.sourceType = .photoLibrary
            imgPicker.allowsEditing = true
            present(imgPicker, animated: true, completion: nil)
        }
    }
    
    
  
    
    @IBAction func saveMovieButton(_ sender: Any) {
        guard let title = movieTitleTextField.text, !title.isEmpty else {
                showAlert(message: "Enter movie title")
                return
            }
            
        let rating =  (movieRatingSlider.value * 100).rounded() / 10
            
            let year = Calendar.current.component(.year, from: releaseYearDatePicker.date)
            
        
            
            let imageName = image
        
            if movie == nil {
                // create new movie
//                let newMovie = Movie(title:     title,
//                                     image: imageName ?? "interstellar",
//                                     rating: rating,
//                                     releaseYear: year,
//                                     genre: self.genre ?? "",
//                                     description: genericDescription)
                
                let newMovie = Movie(
                    id: "10000",
                    title: title,
                    year: "1994",
                    released: "14-10-1994",
                    runtime: "60 min",
                    genre: self.genre,
                    director: "Frank Darabont",
                    writer: "Stephen King, Frank Darabont",
                    actors: "Tim Robbins, Morgan Freeman",
                    plot: genericDescription,
                    language: "English",
                    poster: "",
                    imdbRating: String(rating)
                )
                
                delegate?.addNewMovie(newMovie:  newMovie)
                print("New movie added: \(newMovie.title)")
                
            }
            
            navigationController?.popViewController(animated: true)
    }	
    
    func showAlert(message: String) {
        let alert = UIAlertController(title: "Error",
                                      message: message,
                                      preferredStyle: .alert)
        
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        
        present(alert, animated: true)
    }
    
    
    
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        movieImageView.image = info[.originalImage] as! UIImage
        dismiss(animated: true)
    }
}
