import Foundation

// MARK: - Task Models

enum TaskPriority: Int, Codable, CaseIterable {
    case extremeHigh = 0
    case high = 1
    case medium = 2
    case low = 3
    
    var displayText: String {
        switch self {
        case .extremeHigh: return "极高"
        case .high: return "高"
        case .medium: return "默认"
        case .low: return "低"
        }
    }
    
    var orderValue: Int {
        self.rawValue
    }
}

enum TaskCategory: String, Codable, CaseIterable {
    case regular = "REGULAR"
    case schedule = "SCHEDULE"
    case habit = "HABIT"
    
    var displayText: String {
        switch self {
        case .regular: return "常规任务"
        case .schedule: return "日程"
        case .habit: return "习惯"
        }
    }
}

struct TaskGroup: Identifiable, Codable {
    let id: String
    let name: String
    let color: String?
    let icon: String?
    let createdAt: Date
}

struct RegularTask: Identifiable, Codable {
    let id: String
    let title: String
    let description: String?
    let priority: TaskPriority
    let pomodoroMinutes: Int
    let createdAt: Date
    let lastUsedAt: Date?
    let totalCompletedSessions: Int
    let archived: Bool
    let groupId: String?
    let repeatDays: [Int] // 0=Sunday, 1=Monday, ..., 6=Saturday
}

struct ScheduleEvent: Identifiable, Codable {
    let id: String
    let title: String
    let description: String?
    let priority: TaskPriority
    let scheduledTime: Date
    let pomodoroMinutes: Int
    let completed: Bool
    let createdAt: Date
    let updatedAt: Date
    let groupId: String?
}

struct HabitCompositionEntry: Codable {
    let taskId: String?
    let requiredSessions: Int
}

struct LongTermHabit: Identifiable, Codable {
    let id: String
    let name: String
    let icon: String?
    let description: String?
    let startDate: Date
    let endDate: Date?
    let streakCurrent: Int
    let streakLongest: Int
    let streakLastCompleted: Date?
    let archived: Bool
    let compositions: [HabitCompositionEntry]
    let dailyTargetSessions: Int
}

struct TasksOverview: Codable {
    let regularTasks: [RegularTask]
    let scheduleEvents: [ScheduleEvent]
    let longTermHabits: [LongTermHabit]
}

struct SubtaskItem: Identifiable, Codable {
    let id: String
    let taskId: String?
    let taskTitle: String?
    let requiredSessions: Int
}

struct TaskListItem: Identifiable, Codable {
    let id: String
    let title: String
    let description: String?
    let category: TaskCategory
    let priority: TaskPriority
    let pomodoroMinutes: Int
    let formattedSecondaryInfo: String?
    let groupId: String?
    let groupName: String?
    let groupColor: String?
    let groupIcon: String?
    let repeatDays: [Int]
    let scheduleDate: Date?
    let isCompleted: Bool
    let subtasks: [SubtaskItem]
    
    var hasRepeatPattern: Bool {
        !repeatDays.isEmpty
    }
    
    var repeatPatternText: String? {
        guard !repeatDays.isEmpty else { return nil }
        
        switch repeatDays.count {
        case 7:
            return "每天"
        case 5:
            if repeatDays.sorted() == [1, 2, 3, 4, 5] {
                return "工作日"
            }
        case 2:
            if repeatDays.sorted() == [0, 6] {
                return "周末"
            }
        default:
            break
        }
        
        let dayNames = ["日", "一", "二", "三", "四", "五", "六"]
        let dayText = repeatDays.sorted().map { dayNames[$0] }.joined(separator: "、")
        return dayText
    }
}
