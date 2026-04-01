//
//  ProfileHeaderCollectionReusableView.swift
//  Instagram
//

import UIKit

class ProfileHeaderCollectionReusableView: UICollectionReusableView {

    static let identifier = "ProfileHeaderCollectionReusableView"

    private let profileImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 40
        iv.backgroundColor = .systemGray5
        iv.tintColor = .systemGray3
        return iv
    }()

    private let nameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textAlignment = .left
        return label
    }()

    private let bioLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13)
        label.numberOfLines = 3
        label.textAlignment = .left
        return label
    }()

    private let postsLabel = ProfileHeaderCollectionReusableView.makeStatLabel(title: "Posts")
    private let followersLabel = ProfileHeaderCollectionReusableView.makeStatLabel(title: "Followers")
    private let followingLabel = ProfileHeaderCollectionReusableView.makeStatLabel(title: "Following")

    private let editProfileButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Edit Profile", for: .normal)
        button.setTitleColor(.label, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .semibold)
        button.layer.borderWidth = 1
        button.layer.borderColor = UIColor.systemGray3.cgColor
        button.layer.cornerRadius = 6
        return button
    }()

    private static func makeStatLabel(title: String) -> UIStackView {
        let numberLabel = UILabel()
        numberLabel.font = .systemFont(ofSize: 16, weight: .semibold)
        numberLabel.textAlignment = .center

        let titleLabel = UILabel()
        titleLabel.text = title
        titleLabel.font = .systemFont(ofSize: 12)
        titleLabel.textColor = .secondaryLabel
        titleLabel.textAlignment = .center

        let stack = UIStackView(arrangedSubviews: [numberLabel, titleLabel])
        stack.axis = .vertical
        stack.alignment = .center
        stack.spacing = 2
        return stack
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(profileImageView)
        addSubview(nameLabel)
        addSubview(bioLabel)
        addSubview(postsLabel)
        addSubview(followersLabel)
        addSubview(followingLabel)
        addSubview(editProfileButton)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        let padding: CGFloat = 16
        let avatarSize: CGFloat = 80

        profileImageView.frame = CGRect(x: padding, y: padding, width: avatarSize, height: avatarSize)

        let statsWidth = (width - padding * 2 - avatarSize - 16) / 3
        let statsY = padding + 8
        postsLabel.frame = CGRect(x: profileImageView.right + 16, y: statsY, width: statsWidth, height: 44)
        followersLabel.frame = CGRect(x: postsLabel.right, y: statsY, width: statsWidth, height: 44)
        followingLabel.frame = CGRect(x: followersLabel.right, y: statsY, width: statsWidth, height: 44)

        nameLabel.frame = CGRect(x: padding, y: profileImageView.bottom + 8, width: width - padding * 2, height: 18)
        bioLabel.frame = CGRect(x: padding, y: nameLabel.bottom + 4, width: width - padding * 2, height: 54)

        editProfileButton.frame = CGRect(
            x: padding,
            y: bioLabel.bottom + 8,
            width: width - padding * 2,
            height: 32
        )
    }

    func configure(with user: User) {
        profileImageView.image = UIImage(systemName: user.profileImageName)
        nameLabel.text = user.name
        bioLabel.text = user.bio

        if let postsNumber = postsLabel.arrangedSubviews.first as? UILabel {
            postsNumber.text = "\(user.postCount)"
        }
        if let followersNumber = followersLabel.arrangedSubviews.first as? UILabel {
            followersNumber.text = formatCount(user.followerCount)
        }
        if let followingNumber = followingLabel.arrangedSubviews.first as? UILabel {
            followingNumber.text = formatCount(user.followingCount)
        }
    }

    private func formatCount(_ count: Int) -> String {
        if count >= 1000 {
            return String(format: "%.1fK", Double(count) / 1000.0)
        }
        return "\(count)"
    }
}
