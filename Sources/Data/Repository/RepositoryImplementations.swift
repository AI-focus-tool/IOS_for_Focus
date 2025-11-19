import Foundation

// MARK: - Mock Repository Implementations (for now)

class TaskRepositoryImpl: TaskRepository {
    func getAllTasks() async throws -> TasksOverview {
        // Mock implementation
        return TasksOverview(regularTasks: [], scheduleEvents: [], longTermHabits: [])
    }
    
    func getTaskListItems() async throws -> [TaskListItem] {
        return []
    }
    
    func addRegularTask(_ task: RegularTask) async throws {
        // Mock implementation
    }
    
    func updateRegularTask(_ task: RegularTask) async throws {
        // Mock implementation
    }
    
    func deleteTask(id: String) async throws {
        // Mock implementation
    }
    
    func addScheduleEvent(_ event: ScheduleEvent) async throws {
        // Mock implementation
    }
    
    func updateScheduleEvent(_ event: ScheduleEvent) async throws {
        // Mock implementation
    }
    
    func addLongTermHabit(_ habit: LongTermHabit) async throws {
        // Mock implementation
    }
    
    func updateLongTermHabit(_ habit: LongTermHabit) async throws {
        // Mock implementation
    }
}

class PomodoroRepositoryImpl: PomodoroRepository {
    func getPomodoroOverview() async throws -> PomodoroOverview {
        let today = PomodoroDailySummary(
            dateLabel: "今天",
            focusMinutes: 0,
            completedSessions: 0,
            interruptedSessions: 0
        )
        return PomodoroOverview(
            activeSession: nil,
            todaySessions: [],
            todaySummary: today,
            weeklyTrend: []
        )
    }
    
    func startPomodoroSession(taskId: String?, taskType: TaskCategory?, duration: Int) async throws -> PomodoroSession {
        let session = PomodoroSession(
            id: UUID().uuidString,
            taskId: taskId,
            taskType: taskType,
            taskTitle: nil,
            habitId: nil,
            startedAt: Date(),
            endedAt: nil,
            durationSeconds: duration * 60,
            completed: false,
            interrupted: false
        )
        return session
    }
    
    func completePomodoroSession(id: String) async throws {
        // Mock implementation
    }
    
    func interruptPomodoroSession(id: String) async throws {
        // Mock implementation
    }
    
    func getPomodoroSessions(forDate date: Date) async throws -> [PomodoroSession] {
        return []
    }
}

class StatsRepositoryImpl: StatsRepository {
    func getStatsOverview() async throws -> StatsOverview {
        return StatsOverview(today: nil, weekly: [], monthly: [])
    }
    
    func getDailyStats(forDate date: Date) async throws -> DailyStats? {
        return nil
    }
    
    func getWeeklyStats() async throws -> [DailyStats] {
        return []
    }
    
    func getMonthlyStats() async throws -> [DailyStats] {
        return []
    }
}

class AIRepositoryImpl: AIRepository {
    func getAIDashboard() async throws -> AIDashboard {
        return AIDashboard(latestReport: nil, latestPlan: nil, chatMessages: [])
    }
    
    func getAIReport(period: String) async throws -> AIReport? {
        return nil
    }
    
    func getAIPlan(duration: String) async throws -> AIPlan? {
        return nil
    }
    
    func sendAIChatMessage(content: String) async throws -> AIChatMessage {
        let message = AIChatMessage(
            id: UUID().uuidString,
            role: .user,
            content: content,
            createdAt: Date(),
            metadata: nil
        )
        return message
    }
    
    func getAIChatHistory() async throws -> [AIChatMessage] {
        return []
    }
}

class SocialRepositoryImpl: SocialRepository {
    func getSocialHub() async throws -> SocialHub {
        return SocialHub(rooms: [], buddies: [], posts: [], recentRecords: [])
    }
    
    func getStudyRooms() async throws -> [StudyRoom] {
        return []
    }
    
    func getStudyBuddies() async throws -> [StudyBuddy] {
        return []
    }
    
    func getCommunityPosts() async throws -> [CommunityPost] {
        return []
    }
    
    func joinStudyRoom(roomId: String) async throws {
        // Mock implementation
    }
    
    func leaveStudyRoom(roomId: String) async throws {
        // Mock implementation
    }
}

class NotificationRepositoryImpl: NotificationRepository {
    func getNotifications() async throws -> [ImportantNotification] {
        return []
    }
    
    func markNotificationAsRead(id: String) async throws {
        // Mock implementation
    }
    
    func deleteNotification(id: String) async throws {
        // Mock implementation
    }
}
