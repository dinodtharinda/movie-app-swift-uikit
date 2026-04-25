//
//  TendingCollectionViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//

import UIKit

class TendingCollectionViewCell: UICollectionViewCell {
    static var nibName:String { String(describing: self)}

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

}
