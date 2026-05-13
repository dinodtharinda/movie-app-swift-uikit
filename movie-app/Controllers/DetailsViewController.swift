//
//  DetailsViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit


enum DetailRow: Int, CaseIterable {
    case synopsis
    case casts
    case ratings
    case details
    case space
    
    
    
}

class DetailsViewController: UIViewController {
    var movie: TrendingMovie?
    
    var movieDetails: MovieDetails?
    var movieViewModel = MovieViewModel()
    
    @IBOutlet weak var indicatorLoading: UIActivityIndicatorView!
    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()
        setupLoadingIndicator()
        getTrendingMovie()
        setupTableView()
        setupTableViewHeader()
        self.navigationController?.isNavigationBarHidden = true
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        
    }
    func setupLoadingIndicator(){
        indicatorLoading.isHidden =  false
        indicatorLoading.startAnimating()
    }
    
    func disableLoadingIndicator(){
        indicatorLoading.stopAnimating()
        indicatorLoading.isHidden = true
    }
    
    func setupTableView(){
        tableView.delegate = self
        tableView.dataSource = self
        
        SynopsisTableViewCell.register(inTableView: tableView)
        RatingTableViewCell.register(inTableView: tableView)
        CastTableViewCell.register(inTableView: tableView)
        DetailsTableViewCell.register(inTableView: tableView)
    }
    
    
    func setupTableViewHeader(){
        let view =  DetailsTableHeader(
            frame: .init(x: 0, y: 0, width: 0, height: 380)
        )
        
        
        guard let m = movie else {
            return
        }
        view.setupHeader(movie: m,navController: navigationController!)
        tableView.tableHeaderView = view
        
    }
    
    func getTrendingMovie(){
        DispatchQueue.global(qos: .background).async { [self] in
            Task{
                guard let movieId = await movie?.id else {
                    Task { @MainActor in
                        disableLoadingIndicator()
                    }
                    return
                }

                await movieViewModel.getTrendingMovies()
                
                Task { @MainActor in
                    self.movieDetails = await movieViewModel
                        .getTrendingMovieById(id: movieId)
                    reloadData()
                    
                    try? await Task.sleep(nanoseconds: 1 * 1_000_000_000)
                    
                    disableLoadingIndicator()
                }
                
            }
            
        }
    }
    
    func reloadData(){
        DispatchQueue.main.async{ [weak self] in
            guard let `self` = self else { return }
            self.tableView.reloadData()
            self.tableView.reloadSections([0,0], with: .none)
        }
        
    }
    
}


extension DetailsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return DetailRow.allCases.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let rowType = DetailRow(rawValue: indexPath.row) else { return UITableViewCell() }
        
        switch rowType{
        case .synopsis:
            let cell = SynopsisTableViewCell.dequeue(from: tableView,movieDetails)
            return cell
        case .casts:
            let cell = CastTableViewCell.dequeue(from: tableView, movieDetails)
            return cell
        case .details:
            let cell = DetailsTableViewCell.dequeue(
                from: tableView,
                movieDetails
            )
            return cell
        case .ratings:
            let cell = RatingTableViewCell.dequeue(from: tableView,movieDetails)
            return cell
        case .space:
            let cell = UITableViewCell()
            cell.selectionStyle = .none
            return cell
        }
        
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        guard let rowType = DetailRow(rawValue: indexPath.row) else { return 0 }
        
        switch rowType{
        case .synopsis:
            return UITableView.automaticDimension
        case .casts :
            return 198
        case .ratings:
            return 130.67
        case .details :
            return 275.5
        case .space:
            return 100
        }
    }
    
}


extension DetailsViewController:UITableViewDelegate{
//    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
//        guard let movie else { return nil }
//        
//        let headerOwner = DetailsTableHeader(reuseIdentifier: nil)
//        let nibObjects = Bundle.main.loadNibNamed(DetailsTableHeader.nibName, owner: headerOwner)
//        headerOwner.setupHeader(movie: movie)
//        return nibObjects?.first as? UIView
//    }
//    
//    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
//        350
//    }
    
}
