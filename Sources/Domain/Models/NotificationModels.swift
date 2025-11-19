import Foundation

// MARK: - Notification Models

struct ImportantNotification: Identifiable, Codable {
    let id: String
    let title: String
    let content: String
    let source: String
    let priority: NotificationPriority
    let timestamp: Date
    let actionUrl: String?
}

enum NotificationPriority: String, Codable, CaseIterable {
    case high = "HIGH"
    case medium = "MEDIUM"
    case low = "LOW"
}
