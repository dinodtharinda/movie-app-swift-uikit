//
//  ViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//
import SDWebImage
import UIKit

class ViewController: UIViewController {
    
    
    var data: [TrendingMovie] =  []
    var movieViewModel = MovieViewModel()

    @IBOutlet weak var labelSeeAll: UILabel!
    @IBOutlet weak var imageHero: UIImageView!
    @IBOutlet weak var collectionViewTrending: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
       
        
        SDWebImageManager.shared.imageCache.clear?(with: .all)
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(labelTapped))
        labelSeeAll.addGestureRecognizer(tapGesture)
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        imageHero.clipsToBounds = true
        imageHero.layer.cornerRadius = 8
        labelSeeAll.isUserInteractionEnabled = true
        collectionViewTrending.showsHorizontalScrollIndicator = false
        collectionViewTrending.showsVerticalScrollIndicator = false
        setupCollectionView()
        getTrendingMovie()
        
        
       
    }

    
    func setupCollectionView(){
        collectionViewTrending.delegate = self
        collectionViewTrending.dataSource = self
        
        
        TendingCollectionViewCell.register(tableView: collectionViewTrending)
    }
    
    @objc func labelTapped() {
        performSegue(withIdentifier: "showSearchScreen", sender: nil)
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetailsScreen" {
           
            let desVC = segue.destination as! DetailsViewController
            desVC.data = sender as? TrendingMovie
        }
    }
    
    func getTrendingMovie(){
        DispatchQueue.global(qos: .background).async { [self] in
            Task{
                await movieViewModel.getTrendingMovies()
                
                Task { @MainActor in
                    self.data = movieViewModel.tredingMovies
                    reloadData()
                }
                
            }
            
        }
    }
    
    func reloadData(){
        DispatchQueue.main.async{ [weak self] in
            guard let `self` = self else { return }
            self.collectionViewTrending.reloadData()
        }
       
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
        
        cell.setupData(movie: data[indexPath.row])
        
        return cell
    }
    
}

extension ViewController : UICollectionViewDelegate{
    
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        performSegue(
            withIdentifier: "showDetailsScreen",
            sender: data[indexPath.row]
        )
    }
    
}

extension ViewController : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 152, height: 250)
    }
}


