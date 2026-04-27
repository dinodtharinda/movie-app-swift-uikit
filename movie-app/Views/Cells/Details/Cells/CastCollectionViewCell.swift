//
//  CastCollectionViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-26.
//

import UIKit

class CastCollectionViewCell: UICollectionViewCell {
    static var nibName:String { String(describing: self)}
    
    @IBOutlet weak var labelName: UILabel!
    @IBOutlet weak var imageCast: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
       
    }
    
    static func register (tableView:UICollectionView){
        let nib = UINib(nibName: Self.nibName, bundle: nil)
        tableView.register(nib, forCellWithReuseIdentifier: Self.nibName)
    }
    
    static func dequeue (tableView:UICollectionView, indexPath: IndexPath)-> CastCollectionViewCell{
        let cell = tableView.dequeueReusableCell(
            withReuseIdentifier: Self.nibName,for: indexPath
        ) as! CastCollectionViewCell
        
        return cell;
        
    }
    
    func setupData(cast: Cast){
        imageCast.clipsToBounds = true
        imageCast.layer.cornerRadius = 4
        
        labelName.text = cast.name
        let image = cast.profilePath ?? ""
        let fullURLString = Constants.imagePathURL + "w500\(image)"
        if let url = URL(string: fullURLString) {
            imageCast.sd_setImage(with: url, placeholderImage: UIImage(named: "placeholder"))
        }
    }


}
