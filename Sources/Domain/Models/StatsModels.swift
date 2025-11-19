import Foundation

// MARK: - Stats Models

struct DailyStats: Codable {
    let date: Date
    let totalFocusMinutes: Int
    let totalBreakMinutes: Int
    let completedSessions: Int
    let interruptedSessions: Int
    let taskBreakdown: [TaskFocusBreakdown]
    let habitCompletion: [HabitCompletionStatus]
    let hourlyDistribution: [HourlyFocus]
    
    var totalSessions: Int {
        completedSessions + interruptedSessions
    }
    
    var efficiencyScore: Int {
        guard totalSessions > 0 else { return 0 }
        return Int(Float(completedSessions) / Float(totalSessions) * 100)
    }
}

struct TaskFocusBreakdown: Codable {
    let taskId: String?
    let taskType: TaskCategory?
    let taskTitle: String?
    let sessions: Int
    let focusMinutes: Int
}

struct HabitCompletionStatus: Codable {
    let habitId: String
    let requiredSessions: Int
    let actualSessions: Int
    let completed: Bool
}

struct HourlyFocus: Codable {
    let hour: Int
    let focusMinutes: Int
}

struct StatsOverview: Codable {
    let today: DailyStats?
    let weekly: [DailyStats]
    let monthly: [DailyStats]
    
    var weeklyTotalMinutes: Int {
        weekly.reduce(0) { $0 + $1.totalFocusMinutes }
    }
    
    var weeklyAverageMinutes: Int {
        guard !weekly.isEmpty else { return 0 }
        return weeklyTotalMinutes / weekly.count
    }
    
    var habitCompletionRate: Float {
        let entries = today?.habitCompletion ?? []
        guard !entries.isEmpty else { return 0 }
        let completed = entries.filter { $0.completed }.count
        return Float(completed) / Float(entries.count)
    }
}
