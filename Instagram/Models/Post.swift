//
//  Post.swift
//  Instagram
//

import Foundation

struct Post {
    let id: String
    let username: String
    let userProfileImageName: String
    let imageName: String
    let caption: String
    let likeCount: Int
    let timeAgo: String
    var isLiked: Bool

    static let mockPosts: [Post] = [
        Post(
            id: "1",
            username: "jane_smith",
            userProfileImageName: "person.circle.fill",
            imageName: "photo",
            caption: "Beautiful sunset today 🌅 #nature #photography",
            likeCount: 342,
            timeAgo: "2 hours ago",
            isLiked: false
        ),
        Post(
            id: "2",
            username: "travel_mike",
            userProfileImageName: "person.circle.fill",
            imageName: "photo",
            caption: "Tokyo streets at night ✨ #travel #japan",
            likeCount: 891,
            timeAgo: "5 hours ago",
            isLiked: true
        ),
        Post(
            id: "3",
            username: "foodie_sara",
            userProfileImageName: "person.circle.fill",
            imageName: "photo",
            caption: "Homemade pasta from scratch 🍝 #food #cooking",
            likeCount: 156,
            timeAgo: "1 day ago",
            isLiked: false
        ),
        Post(
            id: "4",
            username: "fitness_alex",
            userProfileImageName: "person.circle.fill",
            imageName: "photo",
            caption: "Morning run done! 🏃‍♂️ #fitness #motivation",
            likeCount: 524,
            timeAgo: "1 day ago",
            isLiked: false
        ),
        Post(
            id: "5",
            username: "art_by_luna",
            userProfileImageName: "person.circle.fill",
            imageName: "photo",
            caption: "New painting finished 🎨 #art #creative",
            likeCount: 1203,
            timeAgo: "2 days ago",
            isLiked: true
        )
    ]
}
