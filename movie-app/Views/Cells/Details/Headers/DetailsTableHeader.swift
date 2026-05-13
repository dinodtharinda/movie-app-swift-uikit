//
//  DetailsTableHeader.swift
//  movie-app
//
//  Created by Dinod Tharinda on 2026-04-24.
//

import UIKit

class DetailsTableHeader: UIView {

   
   
    @IBOutlet weak var buttonBack: UIView!
    @IBOutlet private weak var imageHero: UIImageView!
    @IBOutlet private weak var gradientView: UIView!
    @IBOutlet private weak var labelTitle: UILabel!
    
    private var navController : UINavigationController!
    
    static var nibName:String { String(describing: self)}
    
    let gradientLayer = CAGradientLayer()
   
    func setupHeader(
        movie: TrendingMovie,
        navController : UINavigationController
    ){
        self.navController = navController
        labelTitle?.text = movie.title
        let image = movie.backdropPath ?? ""
        let fullURLString = Constants.imagePathURL + "w500\(image)"
        if let url = URL(string: fullURLString) {
            imageHero.sd_setImage(with: url, placeholderImage: UIImage(named: "placeholder"))
        }
    }
    override init(frame: CGRect) {
        super.init(frame: frame)
        insert()
        setupGradient()
        setupButton()
    }
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        insert()
        setupGradient()
        setupButton()
    }
    
    private func loadNib() -> UIView {
        let nib =  UINib(nibName: Self.nibName, bundle: nil)
        let view = nib.instantiate(withOwner: self, options: nil).first as! UIView
        
        return view
    }
    
    private func insert (){
        let v = loadNib()
        v.translatesAutoresizingMaskIntoConstraints = false
        
        self.addSubview(v)
        
        v.topAnchor.constraint(equalTo: self.topAnchor).isActive = true
        v.bottomAnchor.constraint(equalTo: self.bottomAnchor).isActive = true
        v.leadingAnchor.constraint(equalTo: self.leadingAnchor).isActive = true
        v.trailingAnchor.constraint(equalTo: self.trailingAnchor).isActive = true
    }
    
    private func setupButton(){
        buttonBack.isUserInteractionEnabled = true
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(labelTapped))
                
                // 3. Add it to the label
        buttonBack.addGestureRecognizer(tapGesture)

    }
    
    @objc func labelTapped() {
        print("tapped!")
        self.navController?.popViewController(animated: true)
    }
    
    
    private func setupGradient() {
            // Define colors
        gradientLayer.colors = [UIColor.clear,
                                UIColor.white.cgColor]
            
            // Define direction (top-left to bottom-right)
            gradientLayer.startPoint = CGPoint(x: 0.5, y: 0)
            gradientLayer.endPoint = CGPoint(x: 0.5, y: 1)
            
            // Add to layer
            gradientView.layer.insertSublayer(gradientLayer, at: 0)
    }
    
    override func layoutSubviews() {
            super.layoutSubviews()
            // Ensure the gradient fills the entire view
        gradientLayer.frame = gradientView.bounds
    }
    

    
   
}
