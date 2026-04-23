import UIKit
import Kingfisher

class MovieTableViewController: UITableViewController , CRUDProtocol {
//    let manager = MovieManager()
    var movies : [Movie]?
    
    var url : URL?
    var request : URLRequest?
    var session : URLSession?
    var fetch : URLSessionDataTask?
    var loadingIndicator : UIActivityIndicatorView?
    let baseUrl = "https://fooapi.com/api/movies"

    override func viewDidLoad() {
        super.viewDidLoad()
        
//        movies = manager.allMovies
    
        setupLoadingIndicator()
        // setup api configuration
        setupApiConfig(baseUrl : baseUrl)
        
        // fetch data with handling it
        fetchData()
    
        // setup add button located at right of navigation bar
        self.navigationItem.rightBarButtonItem = UIBarButtonItem(barButtonSystemItem: .add,
                                                            target: self,
                                                            action: #selector(addTapped))
        
       
    }
    
    func setupApiConfig(baseUrl : String) {
        url = URL(string: baseUrl)
        request = URLRequest(url: url!)
        session = URLSession(configuration: URLSessionConfiguration.default)
    }
    
    func setupLoadingIndicator() {
        loadingIndicator = UIActivityIndicatorView(style: .large)
        loadingIndicator!.center = view.center
        loadingIndicator!.startAnimating()
        tableView.backgroundView = loadingIndicator
        view.addSubview(loadingIndicator!)
    }
    
    func fetchData() {
        fetch = session?.dataTask(with: url!) { (data , response , error) in
            print("fetching")
            if let error = error {
                // map error
                DispatchQueue.main.async {
                        let errorResponse = ErrorResponse(message: error.localizedDescription)
                        self.showErrorAlert(message: errorResponse.message ?? "Unknown error")
                    }
                print("error ... ")
                return
            }
            
            guard let response = response as? HTTPURLResponse, (200...299).contains(response.statusCode) else {
                print("Error \(String(describing: response))")
                return
            }
            
            guard let data = data else { return }
            
            
            do {
                let apiResponseModel = try JSONDecoder().decode(ApiResponse.self, from: data)
                self.movies = apiResponseModel.movies

            } catch {
                DispatchQueue.main.async {
                    self.showErrorAlert(message: "Decoding error: \(error.localizedDescription)")
                }
            }
            
            DispatchQueue.main.async {
                self.loadingIndicator?.stopAnimating()
                self.tableView.reloadData()
            }
         
        }
        
        fetch?.resume()
    }
    
    @objc func addTapped() {
        performSegue(withIdentifier: "goToAdd", sender: self)
        print("Plus button tapped")
    }


    override func numberOfSections(in tableView: UITableView) -> Int {
        // #warning Incomplete implementation, return the number of sections
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        // #warning Incomplete implementation, return the number of rows
        return movies?.count ?? 0
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! MovieTableViewCell

        // Configure the cell...
        guard let movie = movies?[indexPath.row] else {return cell}
        
        // Image styling
            cell.movieImage.layer.cornerRadius = cell.movieImage.frame.size.width / 2
            cell.movieImage.clipsToBounds = true

            // Image loading (Kingfisher)
            if let url = URL(string: movie.poster ?? "") {
                cell.movieImage.kf.setImage(
                    with: url,
                    placeholder: UIImage(named: "placeholder"),
                    options: [
                        .transition(.fade(0.3))
                    ]
                )
            }

            // Labels
            cell.movieTitle.text = movie.title

            cell.movieDetail.text = """
            \(movie.genre ?? "Unknown") • \(movie.released ?? "N/A")
            """

            return cell
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        
        if segue.identifier == "goToDetails" {
            
            let detailsViewController = segue.destination as? DetailsViewController
            
            if let indexPath = tableView.indexPathForSelectedRow {
                let selectedMovie = movies?[indexPath.row]
                detailsViewController?.movie = selectedMovie
            }
        } else if segue.identifier == "goToAdd" {
            let addViewController = segue.destination as? AddViewController
            addViewController?.delegate = self
        }
    }
   
    func addNewMovie(newMovie : Movie) {
        movies?.append(newMovie)
        tableView.reloadData()
        print("\(newMovie.title) added successifully.")
    }
    
    func showErrorAlert(message : String) {
        let alert = UIAlertController(
            title: "Error", message: message, preferredStyle: .alert
        )
        
        alert.addAction(UIAlertAction(title: "OK", style: .cancel))
        alert.addAction(UIAlertAction(title: "Retry", style: .default) { _ in
            print("retry")
            self.fetchData()
        })
        
        present(alert, animated: true)
    }

}
