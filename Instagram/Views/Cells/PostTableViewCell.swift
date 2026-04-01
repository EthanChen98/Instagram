//
//  PostTableViewCell.swift
//  Instagram
//

import UIKit

protocol PostTableViewCellDelegate: AnyObject {
    func didTapLikeButton(on cell: PostTableViewCell)
    func didTapCommentButton(on cell: PostTableViewCell)
    func didTapShareButton(on cell: PostTableViewCell)
}

class PostTableViewCell: UITableViewCell {

    static let identifier = "PostTableViewCell"

    weak var delegate: PostTableViewCellDelegate?

    private let profileImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.layer.cornerRadius = 18
        iv.tintColor = .systemGray3
        iv.backgroundColor = .systemGray5
        return iv
    }()

    private let usernameLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        return label
    }()

    private let moreButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "ellipsis"), for: .normal)
        button.tintColor = .label
        return button
    }()

    private let postImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.backgroundColor = .systemGray5
        iv.tintColor = .systemGray3
        return iv
    }()

    private let likeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "heart"), for: .normal)
        button.tintColor = .label
        return button
    }()

    private let commentButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "bubble.right"), for: .normal)
        button.tintColor = .label
        return button
    }()

    private let shareButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "paperplane"), for: .normal)
        button.tintColor = .label
        return button
    }()

    private let bookmarkButton: UIButton = {
        let button = UIButton(type: .system)
        button.setImage(UIImage(systemName: "bookmark"), for: .normal)
        button.tintColor = .label
        return button
    }()

    private let likeCountLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        return label
    }()

    private let captionLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14)
        label.numberOfLines = 0
        return label
    }()

    private let timeLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .secondaryLabel
        return label
    }()

    // MARK: - Init

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        contentView.addSubview(profileImageView)
        contentView.addSubview(usernameLabel)
        contentView.addSubview(moreButton)
        contentView.addSubview(postImageView)
        contentView.addSubview(likeButton)
        contentView.addSubview(commentButton)
        contentView.addSubview(shareButton)
        contentView.addSubview(bookmarkButton)
        contentView.addSubview(likeCountLabel)
        contentView.addSubview(captionLabel)
        contentView.addSubview(timeLabel)

        likeButton.addTarget(self, action: #selector(didTapLike), for: .touchUpInside)
        commentButton.addTarget(self, action: #selector(didTapComment), for: .touchUpInside)
        shareButton.addTarget(self, action: #selector(didTapShare), for: .touchUpInside)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout

    override func layoutSubviews() {
        super.layoutSubviews()
        let padding: CGFloat = 12

        profileImageView.frame = CGRect(x: padding, y: padding, width: 36, height: 36)
        usernameLabel.frame = CGRect(
            x: profileImageView.right + 8,
            y: padding,
            width: contentView.width - profileImageView.right - 50,
            height: 36
        )
        moreButton.frame = CGRect(x: contentView.width - 44, y: padding, width: 36, height: 36)

        postImageView.frame = CGRect(
            x: 0,
            y: profileImageView.bottom + padding,
            width: contentView.width,
            height: contentView.width
        )

        let actionY = postImageView.bottom + 8
        likeButton.frame = CGRect(x: padding, y: actionY, width: 30, height: 30)
        commentButton.frame = CGRect(x: likeButton.right + 8, y: actionY, width: 30, height: 30)
        shareButton.frame = CGRect(x: commentButton.right + 8, y: actionY, width: 30, height: 30)
        bookmarkButton.frame = CGRect(x: contentView.width - padding - 30, y: actionY, width: 30, height: 30)

        likeCountLabel.frame = CGRect(x: padding, y: likeButton.bottom + 6, width: contentView.width - padding * 2, height: 18)

        let captionTop = likeCountLabel.bottom + 4
        let maxCaptionHeight: CGFloat = 60
        captionLabel.frame = CGRect(x: padding, y: captionTop, width: contentView.width - padding * 2, height: maxCaptionHeight)
        captionLabel.sizeToFit()
        captionLabel.frame.origin = CGPoint(x: padding, y: captionTop)

        timeLabel.frame = CGRect(x: padding, y: captionLabel.bottom + 4, width: contentView.width - padding * 2, height: 16)
    }

    override func sizeThatFits(_ size: CGSize) -> CGSize {
        let padding: CGFloat = 12
        let imageSize = size.width
        let headerH: CGFloat = 36 + padding * 2
        let actionsH: CGFloat = 30 + 8
        let likeH: CGFloat = 18 + 6
        let captionH: CGFloat = captionLabel.sizeThatFits(
            CGSize(width: size.width - padding * 2, height: .greatestFiniteMagnitude)
        ).height + 4
        let timeH: CGFloat = 16 + 8
        return CGSize(width: size.width, height: headerH + imageSize + actionsH + likeH + captionH + timeH + padding)
    }

    // MARK: - Configure

    func configure(with post: Post) {
        usernameLabel.text = post.username
        profileImageView.image = UIImage(systemName: post.userProfileImageName)
        postImageView.image = UIImage(systemName: "photo")

        let liked = post.isLiked
        let heartName = liked ? "heart.fill" : "heart"
        likeButton.setImage(UIImage(systemName: heartName), for: .normal)
        likeButton.tintColor = liked ? .systemRed : .label

        likeCountLabel.text = "\(post.likeCount) likes"

        let attr = NSMutableAttributedString(
            string: post.username + " ",
            attributes: [.font: UIFont.systemFont(ofSize: 14, weight: .semibold)]
        )
        attr.append(NSAttributedString(
            string: post.caption,
            attributes: [.font: UIFont.systemFont(ofSize: 14)]
        ))
        captionLabel.attributedText = attr
        timeLabel.text = post.timeAgo
    }

    // MARK: - Actions

    @objc private func didTapLike() {
        delegate?.didTapLikeButton(on: self)
    }

    @objc private func didTapComment() {
        delegate?.didTapCommentButton(on: self)
    }

    @objc private func didTapShare() {
        delegate?.didTapShareButton(on: self)
    }
}
