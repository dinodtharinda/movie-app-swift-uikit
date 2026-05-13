//
//  TendingCollectionViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//

import UIKit
import SDWebImage

class TendingCollectionViewCell: UICollectionViewCell {
    static var nibName:String { String(describing: self)}
    
    @IBOutlet weak var imagePoster: UIImageView!
    @IBOutlet weak var labelMovieName: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    
    static func register (tableView:UICollectionView){
        let nib = UINib(nibName: Self.nibName, bundle: nil)
        tableView.register(nib, forCellWithReuseIdentifier: Self.nibName)
    }
    
    static func dequeue (tableView:UICollectionView, indexPath: IndexPath)-> TendingCollectionViewCell{
        let cell = tableView.dequeueReusableCell(
            withReuseIdentifier: Self.nibName,for: indexPath
        ) as! TendingCollectionViewCell
        
        return cell;
        
    }
    
    
    func setupData(movie:TrendingMovie){
        imagePoster.clipsToBounds = true
        imagePoster.layer.cornerRadius = 4 
        labelMovieName.text = movie.title
        let posterPath = movie.posterPath ?? ""
        let fullURLString = Constants.imagePathURL + "w500\(posterPath)"
        if let url = URL(string: fullURLString) {
            imagePoster.sd_setImage(with: url, placeholderImage: UIImage(named: "placeholder"))
        }
    }

}
