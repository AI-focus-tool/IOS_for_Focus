import Foundation

// MARK: - Pomodoro Models

struct PomodoroSession: Identifiable, Codable {
    let id: String
    let taskId: String?
    let taskType: TaskCategory?
    let taskTitle: String?
    let habitId: String?
    let startedAt: Date
    let endedAt: Date?
    let durationSeconds: Int
    let completed: Bool
    let interrupted: Bool
    
    var isActive: Bool {
        endedAt == nil && !completed
    }
    
    var duration: TimeInterval {
        TimeInterval(durationSeconds)
    }
    
    func formattedStartTime() -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: startedAt)
    }
}

struct PomodoroDailySummary: Codable {
    let dateLabel: String
    let focusMinutes: Int
    let completedSessions: Int
    let interruptedSessions: Int
    
    var completionRate: Float {
        let total = completedSessions + interruptedSessions
        guard total > 0 else { return 0 }
        return Float(completedSessions) / Float(total)
    }
}

struct PomodoroOverview: Codable {
    let activeSession: PomodoroSession?
    let todaySessions: [PomodoroSession]
    let todaySummary: PomodoroDailySummary
    let weeklyTrend: [PomodoroDailySummary]
    
    var totalFocusMinutes: Int {
        todaySummary.focusMinutes
    }
    
    var totalSessions: Int {
        todaySummary.completedSessions + todaySummary.interruptedSessions
    }
    
    var focusHoursLabel: String {
        String(format: "%.1f h", Float(totalFocusMinutes) / 60.0)
    }
}
