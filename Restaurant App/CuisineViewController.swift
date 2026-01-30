//
//  ViewController.swift
//  Restaurant App
//
//  Created by GEU on 28/01/26.
//

import UIKit

class CuisineViewController: UIViewController {
    
    var dataModel : DataModel!
    var cuisines: [Cuisine] = []
    
    @IBOutlet weak var cuisineCollectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cuisines = dataModel.getCuisines()
        //title = "Cuisines"
        cuisineCollectionView.register(UINib(nibName: "CuisineCollectionsViewCell", bundle: nil), forCellWithReuseIdentifier: "cuisine_cell")
        
        guard let layout = cuisineCollectionView.collectionViewLayout as? UICollectionViewFlowLayout
        else { return }
        
        layout.estimatedItemSize = .zero
        layout.itemSize = CGSize(width: self.view.bounds.width, height: 300)
        
        cuisineCollectionView.dataSource = self
        cuisineCollectionView.delegate = self
        view.backgroundColor = .yellow
    }
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?){
//        print("prepare method called")
        
        guard let indexPath = cuisineCollectionView.indexPathsForSelectedItems else{
            return
        }
        
        guard let selectedItemIndexPath = indexPath.first else{
            return
        }
        
        let cuisine = dataModel.getCuisines()[selectedItemIndexPath.row]
        
//        print("prepare method for item selection \(cuisine)")
        
        if let destinationVC = segue.destination as? RestaurantsViewController{
            // send the cuisine to restaurant VC
            destinationVC.selectedCuisine = cuisine
            
            // send the data model to restaurant VC
            destinationVC.dataModel = dataModel
        }
    }
    
}

extension CuisineViewController: UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return cuisines.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "cuisine_cell", for: indexPath)
        let cuisine = cuisines[indexPath.row]
        
        if let cuisineCell = cell as? CuisineCollectionsViewCell{
            cuisineCell.configureCell(cuisine: cuisine)
        }
        return cell
    }
}

extension CuisineViewController: UICollectionViewDelegate{
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let cuisine = cuisines[indexPath.row]
        print("\(cuisine)")
        performSegue(withIdentifier: "cuisine_to_restaurant", sender: self)
    }
}
