import Foundation

// MARK: - AI Models

struct AIReport: Identifiable, Codable {
    let id: String
    let period: String
    let summary: String
    let totalMinutes: Int
    let dailyAverage: Int
    let taskBreakdown: [AIInsightEntry]
    let bestPeriods: [AIInsightEntry]
    let topTasks: [AIInsightEntry]
    let recommendations: [String]
    let focusAreas: [String]
    let generatedAt: Date
}

struct AIPlan: Identifiable, Codable {
    let id: String
    let duration: String
    let summary: String
    let weeklyGoal: [AIInsightEntry]
    let dailyGoal: [AIInsightEntry]
    let recommendations: [String]
    let focusAreas: [String]
    let generatedAt: Date
}

struct AIChatMessage: Identifiable, Codable {
    let id: String
    let role: AIRole
    let content: String
    let createdAt: Date
    let metadata: String?
}

enum AIRole: String, Codable, CaseIterable {
    case user = "USER"
    case assistant = "ASSISTANT"
    case system = "SYSTEM"
}

struct AIInsightEntry: Codable {
    let label: String
    let value: String
    let extra: String?
}

struct AIDashboard: Codable {
    let latestReport: AIReport?
    let latestPlan: AIPlan?
    let chatMessages: [AIChatMessage]
}
