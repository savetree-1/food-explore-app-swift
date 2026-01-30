import UIKit

class MenuViewController: UIViewController {
    // Make accessible so prepare(for:sender:) can set them when instantiated from storyboard
    var restaurant: Restaurant?
    var menuItems: [Dish] = []
    private var collectionView: UICollectionView!
    
    // Keep the programmatic initializer for cases where VC is created in code
    init(restaurant: Restaurant, menuItems: [Dish]) {
        self.restaurant = restaurant
        self.menuItems = menuItems
        super.init(nibName: nil, bundle: nil)
    }
    
    // Support storyboard instantiation
    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    // Public configure method to avoid direct property access from other modules or access-level mismatches
    func configure(restaurant: Restaurant, menuItems: [Dish]) {
        self.restaurant = restaurant
        self.menuItems = menuItems
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationItem.title = restaurant?.name ?? "Menu"
        
        let layout = makeLayout()
        collectionView = UICollectionView(frame: view.bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.backgroundColor = .clear
        collectionView.register(MenuCollectionViewCell.self, forCellWithReuseIdentifier: MenuCollectionViewCell.reuseIdentifier)
        collectionView.dataSource = self
        view.addSubview(collectionView)

        if menuItems.isEmpty {
            let label = UILabel()
            label.text = "No menu available"
            label.textAlignment = .center
            label.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(label)
            NSLayoutConstraint.activate([
                label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
                label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
            ])
        }
    }
    
    private func makeLayout() -> UICollectionViewLayout {
        let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .fractionalHeight(1.0))
        let item = NSCollectionLayoutItem(layoutSize: itemSize)
        item.contentInsets = NSDirectionalEdgeInsets(top: 6, leading: 12, bottom: 6, trailing: 12)

        let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(64))
        let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [item])

        let section = NSCollectionLayoutSection(group: group)
        section.contentInsets = NSDirectionalEdgeInsets(top: 6, leading: 12, bottom: 12, trailing: 12)

        return UICollectionViewCompositionalLayout(section: section)
    }
}

extension MenuViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return menuItems.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: MenuCollectionViewCell.reuseIdentifier, for: indexPath) as? MenuCollectionViewCell else { return UICollectionViewCell() }
        let item = menuItems[indexPath.item]
        cell.configure(with: item)
        return cell
    }
}