//
//  SearchViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class SearchViewController: UIViewController {

    @IBOutlet weak var tableViewSearch: UITableView!
    
    var movieViewModel = MovieViewModel()
    
    var data : [TrendingMovie] = []
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCollectionView()
        getTrendingMovie()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        
    }
    
    func setupCollectionView(){
        tableViewSearch.delegate = self
        tableViewSearch.dataSource = self
        
        MovieTableViewCell.register(inTableView: tableViewSearch)
        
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
            self.tableViewSearch.reloadData()
        }
       
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showDetailsScreen"{
            let desVC = segue.destination as! DetailsViewController
            desVC.data = sender as? TrendingMovie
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
        performSegue(
            withIdentifier: "showDetailsScreen",
            sender: data[indexPath.row]
        )
    }
}
