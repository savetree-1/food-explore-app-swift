import UIKit

class MenuCollectionViewCell: UICollectionViewCell {
    static let reuseIdentifier = "menu_cell"
    
    private let thumbnailImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 6
        iv.translatesAutoresizingMaskIntoConstraints = false
        iv.backgroundColor = .tertiarySystemGroupedBackground
        return iv
    }()
    private let titleLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.systemFont(ofSize: 16)
        l.numberOfLines = 1
        l.translatesAutoresizingMaskIntoConstraints = false
        return l
    }()
    
    private let priceLabel: UILabel = {
        let l = UILabel()
        l.font = UIFont.systemFont(ofSize: 14)
        l.textColor = .secondaryLabel
        l.translatesAutoresizingMaskIntoConstraints = false
        l.setContentHuggingPriority(.required, for: .horizontal)
        return l
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.backgroundColor = .systemBackground
        contentView.layer.cornerRadius = 8
        contentView.layer.masksToBounds = true

        contentView.addSubview(thumbnailImageView)
        contentView.addSubview(titleLabel)
        contentView.addSubview(priceLabel)

        NSLayoutConstraint.activate([
            thumbnailImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 0 ),
            thumbnailImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
//            thumbnailImageView.widthAnchor.constraint(equalToConstant: 40),
//            thumbnailImageView.heightAnchor.constraint(equalToConstant: 40),
            thumbnailImageView.widthAnchor.constraint(equalToConstant: 60),
            thumbnailImageView.heightAnchor.constraint(equalToConstant: 40),


            titleLabel.leadingAnchor.constraint(equalTo: thumbnailImageView.trailingAnchor, constant: 12),
            titleLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            priceLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            priceLabel.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            titleLabel.trailingAnchor.constraint(lessThanOrEqualTo: priceLabel.leadingAnchor, constant: -8)
        ])
    }
    
    required init?(coder: NSCoder) { super.init(coder: coder) }
    
    func configure(with dish: Dish) {
        titleLabel.text = dish.name
        priceLabel.text = String(format: "$%.2f", dish.price)
        priceLabel.textColor = UIColor(
            red: 212/255,
            green: 175/255,
            blue: 55/255,
            alpha: 1
        )
        if let img = UIImage(named: dish.imageName) {
            thumbnailImageView.image = img
        } else if let alt = UIImage(named: dish.name.lowercased()) {
            thumbnailImageView.image = alt
        } else {
            thumbnailImageView.image = UIImage(systemName: "photo")
            thumbnailImageView.tintColor = .secondaryLabel
        }
    }
}
