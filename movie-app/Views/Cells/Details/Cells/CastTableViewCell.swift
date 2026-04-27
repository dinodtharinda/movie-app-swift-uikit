//
//  CastTableViewCell.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class CastTableViewCell: UITableViewCell,AppTableViewCell {
    
    var credits: Credits!

    @IBOutlet weak var collectionView: UICollectionView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    func initialize(_ model: MovieDetails?) {
        credits = model?.credits
        setupCollectionView()
        
    }
    
    func setupCollectionView (){
        collectionView.delegate = self
        collectionView.dataSource =  self
        CastCollectionViewCell.register(tableView: collectionView )
        reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}


extension CastTableViewCell : UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let c = credits else {return 0}
        guard let casts =  c.cast else { return 0 }
        return casts.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = CastCollectionViewCell.dequeue(
            tableView: collectionView,
            indexPath: indexPath
        )
        guard let casts = credits.cast else {
            return UICollectionViewCell()
        }
        cell.setupData(cast: casts[indexPath.row])
        return cell
    }

    func reloadData(){
        DispatchQueue.main.async{ [weak self] in
            guard let `self` = self else { return }
            self.collectionView.reloadData()
        }
       
    }
}

extension CastTableViewCell : UICollectionViewDelegate{
    
}

extension CastTableViewCell : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 80, height: 84)
    }
}
