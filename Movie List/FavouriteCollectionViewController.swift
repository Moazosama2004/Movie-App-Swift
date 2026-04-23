//
//  FavouriteCollectionViewController.swift
//  Movie List
//
//  Created by Moaz on 23/04/2026.
//

import UIKit

class FavouriteCollectionViewController: UICollectionViewController {
    
    var favouriteMovies: [FavouriteMovie] = []
    let emptyStateLabel: UILabel = {
        let label = UILabel()
        label.text = "No Movies Added"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        label.textColor = .gray
        label.translatesAutoresizingMaskIntoConstraints = false
        label.isHidden = true
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.addSubview(emptyStateLabel)

        NSLayoutConstraint.activate([
            emptyStateLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emptyStateLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
        
        loadData()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        loadData()
    }
    
    func loadData() {
        favouriteMovies = SQLiteManager.shared.fetchFavourites()
        
        emptyStateLabel.isHidden = !favouriteMovies.isEmpty
        
        collectionView.reloadData()
    }
    
    override func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    override func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return favouriteMovies.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        let spacing: CGFloat = 10
        let totalSpacing = spacing * 3

        let width = (collectionView.frame.width - totalSpacing) / 2
        return CGSize(width: width, height: width)
    }
    
    override func collectionView(_ collectionView: UICollectionView,
                                 cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath) as! FavouriteCollectionViewCell
        
        let movie = favouriteMovies[indexPath.row]
        
        cell.favMovieTitleLabel.text = movie.title
        cell.favMovieImageView.image = ImageHelper.loadImageFromDocuments(fileName: movie.imagePath)
        
        return cell
    }
}
