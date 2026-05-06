//
//  SearchViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class SearchViewController: UIViewController {

    @IBOutlet private weak var ButtonBack: UIImageView!
    @IBOutlet private weak var tableViewSearch: UITableView!
    
    var movieViewModel = MovieViewModel()
    
    var data : [TrendingMovie] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        getTrendingMovie()
        setupBackButton()
        self.navigationController?.isNavigationBarHidden = true
    }

    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
    }
    
    
    func setupBackButton(){
        ButtonBack.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(pressedButton))
                
                // 3. Add it to the label
        ButtonBack.addGestureRecognizer(tapGesture)
    }
    
    @objc func pressedButton() {
        self.navigationController!.popViewController(animated: true)
    }
    
    func setupCollectionView(){
        tableViewSearch.delegate = self
        tableViewSearch.dataSource = self
        
        MovieTableViewCell.register(inTableView: tableViewSearch)
        
    }
    
    func getTrendingMovie(){
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            
            if let movies = self.movieViewModel.tredingMovies , !movies.isEmpty{
                self.data = movies
                
                reloadData()
            }
        }
        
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
            self.tableViewSearch.reloadData()
        }
       
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetailsScreen"{
            let desVC = segue.destination as! DetailsViewController
            guard let movie =  sender as? TrendingMovie else{
                return
            }
            desVC.movie = movie
        }
    }
    


}


extension SearchViewController : UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return data.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let  cell = MovieTableViewCell.dequeue(from: tableView, data[indexPath.row])
        
        return cell
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 153
    }

    
}

extension SearchViewController : UITableViewDelegate{
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let destinationVC = storyboard.instantiateViewController(
            withIdentifier: "DetailsViewController"
        ) as! DetailsViewController
        
        destinationVC.movie = data[indexPath.row]
        
        
        self.navigationController?.pushViewController(destinationVC, animated: true)
//        performSegue(
//            withIdentifier: "showDetailsScreen",
//            sender: data[indexPath.row]
//        )
    }
}
