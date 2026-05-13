//
//  ViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-23.
//
import SDWebImage
import UIKit

class ViewController: UIViewController {
    
    
    @IBOutlet weak var labelHeroTitle: UILabel!
    @IBOutlet weak var imageHero: UIImageView!
    var data: [TrendingMovie] =  []
    var movieViewModel = MovieViewModel()
    

    @IBOutlet weak var labelSeeAll: UILabel!

    @IBOutlet weak var collectionViewTrending: UICollectionView!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setupSeeAllButton()
        setupCollectionView()
        getTrendingMovie()
    }
    
    func setupSeeAllButton(){
        labelSeeAll.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(seeAllTapped))
                
                // 3. Add it to the label
        labelSeeAll.addGestureRecognizer(tapGesture)
    }

    
    func setupCollectionView(){
        collectionViewTrending.showsHorizontalScrollIndicator = false
        collectionViewTrending.showsVerticalScrollIndicator = false
        collectionViewTrending.delegate = self
        collectionViewTrending.dataSource = self
        TendingCollectionViewCell.register(tableView: collectionViewTrending)
    }
    
    func setupHero(movie:TrendingMovie){
        DispatchQueue.main.async{ [weak self] in
            guard let `self` = self else { return }
            imageHero.isUserInteractionEnabled = true
            
            let tapGesture = UITapGestureRecognizer(target: self, action: #selector(heroTapped))
            imageHero.addGestureRecognizer(tapGesture)
                    // 3. Add it to the label
            self.imageHero.clipsToBounds = true
            self.imageHero.layer.cornerRadius = 8
            self.labelHeroTitle.text = movie.title
            let posterPath = movie.backdropPath ?? ""
            let fullURLString = Constants.imagePathURL + "w500\(posterPath)"
            if let url = URL(string: fullURLString) {
                imageHero
                    .sd_setImage(
                        with: url,
                        placeholderImage: UIImage(named: "placeholder")
                    )
            }
           
            
        }
        
    }
    @objc func heroTapped() {
        performSegue(withIdentifier: "showDetailsScreen", sender: data[0])
    }

    @objc func seeAllTapped() {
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
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            
            if let movies = self.movieViewModel.tredingMovies , !movies.isEmpty{
                self.data = movies
                setupHero(movie: data[0])
                reloadData()
            }
        }
        
        
        DispatchQueue.global(qos: .background).async { [self] in
            Task{
                await movieViewModel.getTrendingMovies()
                Task { @MainActor in
                    self.data = movieViewModel.tredingMovies
            
                    setupHero(movie: data[0])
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
        data.count - 1
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell =  TendingCollectionViewCell.dequeue(
            tableView: collectionView,
            indexPath: indexPath
        )
        cell.setupData(movie: data[indexPath.row + 1])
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
            sender: data[indexPath.row + 1]
        )
    }
    
}

extension ViewController : UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: 152, height: 250)
    }
}


