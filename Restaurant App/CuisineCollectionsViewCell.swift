//
//  CuisineCollectionsViewCell.swift
//  Restaurant App
//
//  Created by GEU on 28/01/26.
//

import UIKit

class CuisineCollectionsViewCell: UICollectionViewCell {
    
    
    @IBOutlet weak var imageView: UIImageView!
    
    @IBOutlet weak var cuisineLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configureCell(cuisine: Cuisine){
        imageView.image = UIImage(named: cuisine.imageName)
        cuisineLabel.text = cuisine.rawValue
    }

}
