//
//  PhotoGridCollectionViewCell.swift
//  Instagram
//

import UIKit

class PhotoGridCollectionViewCell: UICollectionViewCell {

    static let identifier = "PhotoGridCollectionViewCell"

    private let imageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.backgroundColor = .systemGray5
        iv.tintColor = .systemGray3
        return iv
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.addSubview(imageView)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        imageView.frame = contentView.bounds
    }

    func configure(with post: Post) {
        imageView.image = UIImage(systemName: "photo")
    }
}
