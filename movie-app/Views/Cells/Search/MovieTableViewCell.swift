//
//  MovieTableViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//

import UIKit

class MovieTableViewCell: UITableViewCell,AppTableViewCell {
    


    @IBOutlet weak var labelRating: UILabel!
    @IBOutlet weak var labelTitle: UILabel!
    @IBOutlet weak var imagePoster: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.selectionStyle = .none
        
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        labelTitle.text = ""
        labelRating.text = ""
        
    }
    
    func initialize(_ model: TrendingMovie?) {
        guard let model else { return }
        
        labelTitle.text = model.title
        labelRating.text = String(format: "%.1f", model.voteAverage ?? 0)
        let posterPath = model.posterPath ?? ""
        let fullURLString = Constants.imagePathURL + "w500\(posterPath)"
        if let url = URL(string: fullURLString) {
            imagePoster.sd_setImage(with: url, placeholderImage: UIImage(named: "placeholder"))
        }
        
    }
    
    

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
}
