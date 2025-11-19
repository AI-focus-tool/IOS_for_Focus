import Foundation

// MARK: - Pomodoro Settings

struct PomodoroSettings: Codable, Equatable {
    var workDurationMinutes: Int = 25
    var breakDurationMinutes: Int = 5
    var longBreakDurationMinutes: Int = 15
    var sessionsUntilLongBreak: Int = 4
    var autoStartBreak: Bool = true
    var autoStartSession: Bool = false
    var soundEnabled: Bool = true
    var vibrationEnabled: Bool = true
    var showNotifications: Bool = true
    
    static let shared = PomodoroSettings()
    
    func workDuration() -> TimeInterval {
        TimeInterval(workDurationMinutes * 60)
    }
    
    func breakDuration(isLongBreak: Bool) -> TimeInterval {
        TimeInterval((isLongBreak ? longBreakDurationMinutes : breakDurationMinutes) * 60)
    }
}

// MARK: - Pomodoro Timer State

enum PomodoroPhase {
    case work
    case shortBreak
    case longBreak
}

struct PomodoroTimerState {
    let sessionId: String?
    let taskTitle: String?
    let totalDuration: TimeInterval
    let remainingSeconds: Int
    let isRunning: Bool
    let phase: PomodoroPhase
    let sessionCount: Int
    
    var progress: Float {
        guard totalDuration > 0 else { return 0 }
        return Float(Int(totalDuration) - remainingSeconds) / Float(Int(totalDuration))
    }
    
    var formattedTime: String {
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
}

// MARK: - Pomodoro UI State

struct PomodoroUIState {
    let overview: PomodoroOverview?
    let timerState: PomodoroTimerState?
    let isLoading: Bool
    let errorMessage: String?
    let settings: PomodoroSettings
}
