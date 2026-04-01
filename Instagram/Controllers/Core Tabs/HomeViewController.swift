//
//  HomeViewController.swift
//  Instagram
//
//  Created by Ethan Chen on 6/6/21.
//

import Firebase
import UIKit

class HomeViewController: UIViewController {

    private var posts: [Post] = Post.mockPosts

    private let tableView: UITableView = {
        let tv = UITableView()
        tv.register(PostTableViewCell.self, forCellReuseIdentifier: PostTableViewCell.identifier)
        tv.separatorStyle = .none
        tv.showsVerticalScrollIndicator = false
        return tv
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        view.addSubview(tableView)
        tableView.delegate = self
        tableView.dataSource = self
        setupNavigationBar()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.frame = view.bounds
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        handleNotAuthenticated()
    }

    // MARK: - Setup

    private func setupNavigationBar() {
        navigationItem.leftBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "camera"),
            style: .plain,
            target: self,
            action: #selector(didTapCamera)
        )
        navigationItem.rightBarButtonItem = UIBarButtonItem(
            image: UIImage(systemName: "paperplane"),
            style: .plain,
            target: self,
            action: #selector(didTapMessages)
        )

        let logoLabel = UILabel()
        logoLabel.text = "Instagram"
        logoLabel.font = .italicSystemFont(ofSize: 24)
        navigationItem.titleView = logoLabel
    }

    private func handleNotAuthenticated() {
        if Auth.auth().currentUser == nil {
            let logInVC = LoginViewController()
            present(logInVC, animated: true)
        }
    }

    // MARK: - Actions

    @objc private func didTapCamera() {
        let vc = CameraViewController()
        vc.modalPresentationStyle = .fullScreen
        present(vc, animated: true)
    }

    @objc private func didTapMessages() {}
}

// MARK: - UITableViewDataSource

extension HomeViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return posts.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: PostTableViewCell.identifier,
            for: indexPath
        ) as? PostTableViewCell else {
            return UITableViewCell()
        }
        cell.configure(with: posts[indexPath.row])
        cell.delegate = self
        return cell
    }
}

// MARK: - UITableViewDelegate

extension HomeViewController: UITableViewDelegate {
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        let padding: CGFloat = 12
        let headerH: CGFloat = 36 + padding * 2
        let imageH: CGFloat = view.width
        let actionsH: CGFloat = 30 + 8
        let likeH: CGFloat = 18 + 6
        let captionH: CGFloat = 54
        let timeH: CGFloat = 24
        return headerH + imageH + actionsH + likeH + captionH + timeH
    }
}

// MARK: - PostTableViewCellDelegate

extension HomeViewController: PostTableViewCellDelegate {
    func didTapLikeButton(on cell: PostTableViewCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        var post = posts[indexPath.row]
        post.isLiked.toggle()
        let newLikeCount = post.likeCount + (post.isLiked ? 1 : -1)
        posts[indexPath.row] = Post(
            id: post.id,
            username: post.username,
            userProfileImageName: post.userProfileImageName,
            imageName: post.imageName,
            caption: post.caption,
            likeCount: newLikeCount,
            timeAgo: post.timeAgo,
            isLiked: post.isLiked
        )
        tableView.reloadRows(at: [indexPath], with: .none)
    }

    func didTapCommentButton(on cell: PostTableViewCell) {
        let vc = PostViewController()
        vc.title = "Comments"
        navigationController?.pushViewController(vc, animated: true)
    }

    func didTapShareButton(on cell: PostTableViewCell) {
        guard let indexPath = tableView.indexPath(for: cell) else { return }
        let post = posts[indexPath.row]
        let vc = UIActivityViewController(activityItems: [post.caption], applicationActivities: nil)
        present(vc, animated: true)
    }
}
