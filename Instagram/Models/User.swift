//
//  User.swift
//  Instagram
//

import Foundation

struct User {
    let username: String
    let name: String
    let bio: String
    let profileImageName: String
    let postCount: Int
    let followerCount: Int
    let followingCount: Int
    var posts: [Post]

    static let mockCurrentUser = User(
        username: "john_doe",
        name: "John Doe",
        bio: "iOS Developer | Photography Lover 📸\nLife is beautiful ✨",
        profileImageName: "person.circle.fill",
        postCount: 24,
        followerCount: 1280,
        followingCount: 342,
        posts: Post.mockPosts
    )
}
