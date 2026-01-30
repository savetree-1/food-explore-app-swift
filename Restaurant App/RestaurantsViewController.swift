//
//  RestaurantsViewController.swift
//  Restaurant App
//
//  Created by GEU on 28/01/26.
//

import UIKit

class RestaurantsViewController: UIViewController {
    
    var dataModel : DataModel?
    var selectedCuisine: Cuisine?
    var restaurants: [Restaurant] = []
    var selectedRestaurant: Restaurant? // for segue-based navigation
    
    @IBOutlet weak var restaurantsCollectionView: UICollectionView!
    override func viewDidLoad() {
        super.viewDidLoad()
        if let dataModel = dataModel {
            dataModel.loadSampleRestaurants()
        }
        if let selectedCuisine = selectedCuisine, let dataModel = dataModel {
            restaurants = dataModel.getRestaurantsForCuisine(cuisine: selectedCuisine)
        } else if let dataModel = dataModel {
            restaurants = dataModel.getRestaurants()
        }
        view.backgroundColor = .yellow
    
        
        restaurantsCollectionView.register(UINib(nibName: "RestaurantsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "restaurant_cell")
        
//        if let flowLayout = restaurantsCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
//            flowLayout.estimatedItemSize = .zero
//            flowLayout.itemSize = CGSize(width: self.view.bounds.width, height: 300)
//        }
        
            
        func generateLayout() -> UICollectionViewLayout {
            let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .fractionalHeight(1.0))
            let item = NSCollectionLayoutItem(layoutSize: itemSize)
            let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(150.0))
            let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, repeatingSubitem: item, count: 2)
            group.interItemSpacing = .fixed(8)
            let section = NSCollectionLayoutSection(group: group)
            section.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 10, bottom: 0, trailing: 10)
            let layout = UICollectionViewCompositionalLayout(section: section)
            
            return layout
        }
        let layout = generateLayout()
        restaurantsCollectionView.setCollectionViewLayout(layout, animated: true)
        restaurantsCollectionView.dataSource = self
        restaurantsCollectionView.delegate = self // set delegate for selection handling
    }

    
    /*
    // MARK: - Navigation

    // In a storyboard-based application, you will often want to do a little preparation before navigation
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        // Get the new view controller using segue.destination.
        // Pass the selected object to the new view controller.
    }
    */

}


extension RestaurantsViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard self.selectedCuisine != nil else { return 0 }
        return restaurants.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: "restaurant_cell",
            for: indexPath
        )

        guard let restaurantCell = cell as? RestaurantsCollectionViewCell else {
            return cell
        }

        let restaurant = restaurants[indexPath.row]
        restaurantCell.configureCell(restaurant: restaurant)

 
        restaurantCell.imageView.layer.cornerRadius = 10
        restaurantCell.imageView.clipsToBounds = true

        restaurantCell.layer.shadowColor = UIColor.black.cgColor
        restaurantCell.layer.shadowOpacity = 0.25
        restaurantCell.layer.shadowOffset = CGSize(width: 0, height: 4)
        restaurantCell.layer.shadowRadius = 6
        restaurantCell.layer.masksToBounds = false

        return restaurantCell
    }


    
}

extension RestaurantsViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        guard indexPath.item < restaurants.count else { return }
        selectedRestaurant = restaurants[indexPath.item]
        performSegue(withIdentifier: "showMenu", sender: self)
    }

    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if segue.identifier == "showMenu" {
            guard let dest = segue.destination as? MenuViewController, let restaurant = selectedRestaurant, let dataModel = dataModel else { return }
            dest.configure(restaurant: restaurant, menuItems: dataModel.getMenuForRestaurant(restaurant: restaurant))
        }
    }
}