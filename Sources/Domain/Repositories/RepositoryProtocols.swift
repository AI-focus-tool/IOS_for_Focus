import Foundation

// MARK: - Task Repository Protocol

protocol TaskRepository {
    func getAllTasks() async throws -> TasksOverview
    func getTaskListItems() async throws -> [TaskListItem]
    func addRegularTask(_ task: RegularTask) async throws
    func updateRegularTask(_ task: RegularTask) async throws
    func deleteTask(id: String) async throws
    func addScheduleEvent(_ event: ScheduleEvent) async throws
    func updateScheduleEvent(_ event: ScheduleEvent) async throws
    func addLongTermHabit(_ habit: LongTermHabit) async throws
    func updateLongTermHabit(_ habit: LongTermHabit) async throws
}

// MARK: - Pomodoro Repository Protocol

protocol PomodoroRepository {
    func getPomodoroOverview() async throws -> PomodoroOverview
    func startPomodoroSession(taskId: String?, taskType: TaskCategory?, duration: Int) async throws -> PomodoroSession
    func completePomodoroSession(id: String) async throws
    func interruptPomodoroSession(id: String) async throws
    func getPomodoroSessions(forDate date: Date) async throws -> [PomodoroSession]
}

// MARK: - Stats Repository Protocol

protocol StatsRepository {
    func getStatsOverview() async throws -> StatsOverview
    func getDailyStats(forDate date: Date) async throws -> DailyStats?
    func getWeeklyStats() async throws -> [DailyStats]
    func getMonthlyStats() async throws -> [DailyStats]
}

// MARK: - AI Repository Protocol

protocol AIRepository {
    func getAIDashboard() async throws -> AIDashboard
    func getAIReport(period: String) async throws -> AIReport?
    func getAIPlan(duration: String) async throws -> AIPlan?
    func sendAIChatMessage(content: String) async throws -> AIChatMessage
    func getAIChatHistory() async throws -> [AIChatMessage]
}

// MARK: - Social Repository Protocol

protocol SocialRepository {
    func getSocialHub() async throws -> SocialHub
    func getStudyRooms() async throws -> [StudyRoom]
    func getStudyBuddies() async throws -> [StudyBuddy]
    func getCommunityPosts() async throws -> [CommunityPost]
    func joinStudyRoom(roomId: String) async throws
    func leaveStudyRoom(roomId: String) async throws
}

// MARK: - Notification Repository Protocol

protocol NotificationRepository {
    func getNotifications() async throws -> [ImportantNotification]
    func markNotificationAsRead(id: String) async throws
    func deleteNotification(id: String) async throws
}
