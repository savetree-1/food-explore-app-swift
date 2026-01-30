//
//  RestaurantsCollectionViewCell.swift
//  Restaurant App
//
//  Created by GEU on 28/01/26.
//

import UIKit

class RestaurantsCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var imageView: UIImageView!
    @IBOutlet weak var restaurantNameLabel: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configureCell(restaurant: Restaurant){
        if let imageName = restaurant.images.first{
            imageView.image = UIImage(named: imageName)
        }
        
        restaurantNameLabel.text = restaurant.name
        
        
    }

}
