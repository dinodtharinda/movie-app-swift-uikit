//
//  SynopsisTableViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class SynopsisTableViewCell: UITableViewCell,AppTableViewCell {
    typealias CellModel = MovieDetails


    @IBOutlet weak var labelSynopsis: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func initialize(_ model: MovieDetails?) {
        guard let overview =  model?.overview else { return }
        labelSynopsis.text = overview
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
