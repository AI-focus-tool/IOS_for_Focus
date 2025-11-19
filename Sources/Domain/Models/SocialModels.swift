import Foundation

// MARK: - Social Models

struct StudyRoom: Identifiable, Codable {
    let id: String
    let name: String
    let icon: String?
    let currentMembers: Int
    let maxMembers: Int
    let duration: Int
    let tags: [String]
    let isPublic: Bool
    let createdBy: String
    let createdAt: Date
    let description: String?
}

struct StudyBuddy: Identifiable, Codable {
    let id: String
    let name: String
    let avatar: String?
    let tags: [String]
    let totalHours: Int
    let dailyAverage: Int
    let streak: Int
    let bio: String?
}

struct CommunityPost: Identifiable, Codable {
    let id: String
    let author: String
    let avatar: String?
    let content: String
    let tags: [String]
    let images: [String]
    let likes: Int
    let comments: Int
    let shares: Int
    let createdAt: Date
}

struct StudyRecord: Identifiable, Codable {
    let id: String
    let roomId: String
    let roomName: String
    let duration: Int
    let date: String
    let participants: Int
    let score: Int
}

struct SocialHub: Codable {
    let rooms: [StudyRoom]
    let buddies: [StudyBuddy]
    let posts: [CommunityPost]
    let recentRecords: [StudyRecord]
}
