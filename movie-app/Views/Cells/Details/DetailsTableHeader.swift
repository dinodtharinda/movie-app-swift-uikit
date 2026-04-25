//
//  DetailsTableHeader.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class DetailsTableHeader: UITableViewHeaderFooterView {

    @IBOutlet weak var viewGradient: UIView!
    static var nibName:String { String(describing: self)}
    
//    let gradientLayer = CAGradientLayer()
   
    func setupHeader(){
//        setupGradient()
    }
    
    
//    func setupGradient(){
//        gradientLayer.frame = viewGradient.bounds
//        gradientLayer.colors = [
//            UIColor.clear.cgColor,
//            UIColor.clear.cgColor,
//            UIColor.white.cgColor
//        ]
//        
//        gradientLayer.startPoint = CGPoint(x: 0.5, y: 0.0) // Middle Top
//        gradientLayer.endPoint = CGPoint(x: 0.5, y: 1.0)   // Middle Bottom
//
//        viewGradient.layer.insertSublayer(gradientLayer, at: 0)
//    }
    
    static func register (tableView: UITableView){
        let nib =  UINib(nibName: Self.nibName, bundle: nil)
        tableView
            .register(
                nib,
                forHeaderFooterViewReuseIdentifier: Self.nibName
            )
    }
    
    static func dequeue (tableView: UITableView) -> DetailsTableHeader {
        let header = tableView.dequeueReusableHeaderFooterView(
            withIdentifier: Self.nibName,
        ) as! DetailsTableHeader
        return header
    }
    
}
