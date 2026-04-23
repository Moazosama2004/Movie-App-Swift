//
//  MovieTableViewCell.swift
//  Movie List
//
//  Created by Moaz on 19/04/2026.
//

import UIKit

class MovieTableViewCell: UITableViewCell {


    @IBOutlet weak var movieImage: UIImageView!
    
    @IBOutlet weak var movieDetail: UILabel!
    @IBOutlet weak var movieTitle: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
