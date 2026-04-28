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
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupHeroImage()
        setupSeeAllButton()
        setupCollectionView()
        getTrendingMovie()
    }
    
    func setupSeeAllButton(){
        labelSeeAll.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(labelTapped))
                
                // 3. Add it to the label
        labelSeeAll.addGestureRecognizer(tapGesture)
    }
    
    
    
    func setupHeroImage(){
        imageHero.clipsToBounds = true
        imageHero.layer.cornerRadius = 8
    }

    
    func setupCollectionView(){
        collectionViewTrending.showsHorizontalScrollIndicator = false
        collectionViewTrending.showsVerticalScrollIndicator = false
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
            guard let movie = sender as? TrendingMovie else {
                print("Error: Sender is not a TrendingMovie. It is actually: \(type(of: sender))")
                return
            }
            desVC.movie = movie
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
    
    func collectionView(_ collectionView: UICollectionView,
                            layout collectionViewLayout: UICollectionViewLayout,
                            insetForSectionAt section: Int) -> UIEdgeInsets {
            
            return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 20)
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


