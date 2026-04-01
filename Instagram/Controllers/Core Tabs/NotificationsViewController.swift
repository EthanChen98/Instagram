//
//  NotificationsViewController.swift
//  Instagram
//
//  Created by Ethan Chen on 6/6/21.
//

import UIKit

struct Notification {
    let username: String
    let action: String
    let timeAgo: String
    let iconName: String

    static let mockNotifications: [Notification] = [
        Notification(username: "jane_smith", action: "liked your photo.", timeAgo: "2m", iconName: "heart.fill"),
        Notification(username: "travel_mike", action: "started following you.", timeAgo: "15m", iconName: "person.fill"),
        Notification(username: "foodie_sara", action: "commented: \"Amazing shot!\"", timeAgo: "1h", iconName: "bubble.right.fill"),
        Notification(username: "fitness_alex", action: "liked your photo.", timeAgo: "3h", iconName: "heart.fill"),
        Notification(username: "art_by_luna", action: "started following you.", timeAgo: "5h", iconName: "person.fill"),
        Notification(username: "music_jay", action: "liked your photo.", timeAgo: "1d", iconName: "heart.fill"),
        Notification(username: "chef_mario", action: "commented: \"Love this!\"", timeAgo: "2d", iconName: "bubble.right.fill"),
        Notification(username: "photo_kim", action: "tagged you in a photo.", timeAgo: "3d", iconName: "tag.fill")
    ]
}

class NotificationsViewController: UIViewController {

    private let tableView: UITableView = {
        let tv = UITableView()
        tv.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tv.separatorInset = UIEdgeInsets(top: 0, left: 70, bottom: 0, right: 0)
        return tv
    }()

    private let notifications = Notification.mockNotifications

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        navigationItem.title = "Activity"
        view.addSubview(tableView)
        tableView.delegate = self
        tableView.dataSource = self
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        tableView.frame = view.bounds
    }
}

// MARK: - UITableViewDataSource & Delegate

extension NotificationsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notifications.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let notif = notifications[indexPath.row]

        var config = cell.defaultContentConfiguration()
        config.image = UIImage(systemName: notif.iconName)
        config.imageProperties.tintColor = notif.iconName.contains("heart") ? .systemRed : .systemBlue
        config.text = notif.username
        config.textProperties.font = .systemFont(ofSize: 14, weight: .semibold)
        let secondary = NSMutableAttributedString(
            string: notif.action + " ",
            attributes: [.font: UIFont.systemFont(ofSize: 14), .foregroundColor: UIColor.label]
        )
        secondary.append(NSAttributedString(
            string: notif.timeAgo,
            attributes: [.font: UIFont.systemFont(ofSize: 13), .foregroundColor: UIColor.secondaryLabel]
        ))
        config.secondaryAttributedText = secondary
        config.secondaryTextProperties.numberOfLines = 2
        cell.contentConfiguration = config
        cell.selectionStyle = .none
        return cell
    }

    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
}
