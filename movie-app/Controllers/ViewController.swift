//
//  ViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//

import UIKit

class ViewController: UIViewController {
    
    
    var data =  ["Hellow","world","sdf","asdfas","asdfasdf","asdfasfd","asdfas"]

    @IBOutlet weak var collectionViewTrending: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
//        // Set the height constraint
//        let heightConstraint = collectionViewTrending.heightAnchor.constraint(equalToConstant: 254)
//        
//        let widthConstraint = collectionViewTrending.widthAnchor.constraint(equalToConstant: 140)
//        heightConstraint.isActive = true
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        setupCollectionView()
    }
    
    
    func setupCollectionView(){
        collectionViewTrending.delegate = self
        collectionViewTrending.dataSource = self
        
        
        TendingCollectionViewCell.register(tableView: collectionViewTrending)
    }
    

}


extension ViewController : UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        data.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell =  TendingCollectionViewCell.dequeue(
            tableView: collectionView,
            indexPath: indexPath
        )
        
        return cell
    }
    
    

}

extension ViewController : UICollectionViewDelegate{
    
}

extension ViewController : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 152, height: 250)
    }
}


