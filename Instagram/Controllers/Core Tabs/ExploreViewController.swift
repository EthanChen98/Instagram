//
//  ExploreViewController.swift
//  Instagram
//
//  Created by Ethan Chen on 6/6/21.
//

import UIKit

class ExploreViewController: UIViewController {

    private let searchController = UISearchController(searchResultsController: nil)

    private let collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumInteritemSpacing = 1
        layout.minimumLineSpacing = 1
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .systemBackground
        cv.register(PhotoGridCollectionViewCell.self, forCellWithReuseIdentifier: PhotoGridCollectionViewCell.identifier)
        return cv
    }()

    private var posts: [Post] = Post.mockPosts + Post.mockPosts + Post.mockPosts

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationItem.title = "Explore"

        searchController.searchBar.placeholder = "Search"
        searchController.obscuresBackgroundDuringPresentation = false
        navigationItem.searchController = searchController

        view.addSubview(collectionView)
        collectionView.delegate = self
        collectionView.dataSource = self
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        collectionView.frame = view.bounds
    }
}

// MARK: - UICollectionViewDataSource

extension ExploreViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return posts.count
    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: PhotoGridCollectionViewCell.identifier,
            for: indexPath
        ) as? PhotoGridCollectionViewCell else {
            return UICollectionViewCell()
        }
        cell.configure(with: posts[indexPath.item])
        return cell
    }
}

// MARK: - UICollectionViewDelegate & DelegateFlowLayout

extension ExploreViewController: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func collectionView(
        _ collectionView: UICollectionView,
        layout collectionViewLayout: UICollectionViewLayout,
        sizeForItemAt indexPath: IndexPath
    ) -> CGSize {
        // Every 5th item is larger (featured)
        let isFeatured = indexPath.item % 5 == 0
        let fullWidth = view.width
        let thirdWidth = (fullWidth - 2) / 3
        return isFeatured
            ? CGSize(width: thirdWidth * 2 + 1, height: thirdWidth * 2 + 1)
            : CGSize(width: thirdWidth, height: thirdWidth)
    }

    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let vc = PostViewController()
        vc.title = "Post"
        navigationController?.pushViewController(vc, animated: true)
    }
}
