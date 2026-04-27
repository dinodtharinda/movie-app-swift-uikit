//
//  DetailsTableViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-26.
//

import UIKit

class DetailsTableViewCell: UITableViewCell, AppTableViewCell {
    typealias CellModel = MovieDetails


    @IBOutlet weak var labelLanguage: UILabel!
    @IBOutlet weak var labelStatus: UILabel!
    @IBOutlet weak var labelDirector: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func initialize(_ model: MovieDetails?) {
        
        guard let m =  model else {
            return
        }
        labelLanguage.text = m.spokenLanguages![0].englishName ?? ""
        labelStatus.text = m.status
        
        
        
        let dir = m.credits?.crew?.filter{
            c in
            if c.job == "Director"{
                return true
            }else
            {
                return false
            }
        }
        
        guard let d = dir?.first else {
            return
        }
        labelDirector.text = d.name
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    
}
