//
//  DetailsViewController.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class DetailsViewController: UIViewController {
    var data: TrendingMovie!

    @IBOutlet weak var tableView: UITableView!
    override func viewDidLoad() {
        super.viewDidLoad()

        setupTableView()
    }
    
    func setupTableView(){
        tableView.delegate = self
        tableView.dataSource = self

        MovieTableViewCell.register(inTableView: tableView)

    }

}


extension DetailsViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        0
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = MovieTableViewCell.dequeue(from: tableView)
        return cell
    }
}


extension DetailsViewController:UITableViewDelegate{
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerOwner = DetailsTableHeader(reuseIdentifier: nil)
        let nibObjects = Bundle.main.loadNibNamed(DetailsTableHeader.nibName, owner: headerOwner)
        return nibObjects?.first as? UIView
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        438
    }
    
}
