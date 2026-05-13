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
    
    enum Section{
        case all
    }
    
    var dataSource: UITableViewDiffableDataSource<Section,TrendingMovie>!
    
    //    var data : [TrendingMovie] = []
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupTableView()
        configureDataSource()
        getTrendingMovie()
        setupBackButton()
        self.navigationController?.isNavigationBarHidden = true
    }
    
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
    }
    
    
    func setupTableView(){
        tableViewSearch.delegate = self
        //        tableViewSearch.dataSource = self
        
        MovieTableViewCell.register(inTableView: tableViewSearch)
        
    }
    private func configureDataSource(){
        dataSource = UITableViewDiffableDataSource<Section,TrendingMovie>(
            tableView: tableViewSearch,
            cellProvider: { tableView, indexPath, movie -> UITableViewCell in
                let cell = MovieTableViewCell.dequeue(from: tableView,movie)
                return cell
                
            }
        )
        
    }
    
    func getTrendingMovie() {
        Task {
            
            
            await MainActor.run {
                guard let movies = movieViewModel.tredingMovies, !movies.isEmpty else { return }
                var snapshot = NSDiffableDataSourceSnapshot<Section, TrendingMovie>()
                snapshot.appendSections([.all])
                snapshot.appendItems(movies)
                dataSource.apply(snapshot, animatingDifferences: true)
            }

            await movieViewModel.getTrendingMovies()

            await MainActor.run {
                guard let movies = movieViewModel.tredingMovies, !movies.isEmpty else { return }
                var snapshot = NSDiffableDataSourceSnapshot<Section, TrendingMovie>()
                snapshot.appendSections([.all])
                snapshot.appendItems(movies)
                dataSource.apply(snapshot, animatingDifferences: true)
            }
        }
    }
    
    @objc func pressedButton() {
        self.navigationController!.popViewController(animated: true)
    }
    
    func setupBackButton(){
        ButtonBack.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(pressedButton))
        
        // 3. Add it to the label
        ButtonBack.addGestureRecognizer(tapGesture)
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


//extension SearchViewController : UITableViewDataSource{
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return data.count
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let  cell = MovieTableViewCell.dequeue(from: tableView, data[indexPath.row])
//
//        return cell
//    }
//
//
//    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
//        return 153
//    }
//
//
//}

extension SearchViewController : UITableViewDelegate{
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        let destinationVC = storyboard.instantiateViewController(
            withIdentifier: "DetailsViewController"
        ) as! DetailsViewController
        
        
        
//        destinationVC.movie = data[indexPath.row]
        if let selectedMovie = dataSource.itemIdentifier(for: indexPath){
            self.navigationController?.pushViewController(destinationVC, animated: true)

        }
        
                //        performSegue(
        //            withIdentifier: "showDetailsScreen",
        //            sender: data[indexPath.row]
        //        )
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        153
    }
}
