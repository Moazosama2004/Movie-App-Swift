//
//  FavouriteCollectionViewCell.swift
//  Movie List
//
//  Created by Moaz on 23/04/2026.
//

import UIKit

class FavouriteCollectionViewCell: UICollectionViewCell {
    @IBOutlet weak var favMovieImageView: UIImageView!
    
    @IBOutlet weak var favMovieTitleLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        
        favMovieImageView.layer.cornerRadius = 12
        favMovieImageView.clipsToBounds = true
    }
}
