import Foundation
import SwiftUI

// MARK: - Service Container (Dependency Injection)

@MainActor
class ServiceContainer {
    static let shared = ServiceContainer()
    
    // Repositories
    lazy var taskRepository: TaskRepository = TaskRepositoryImpl()
    lazy var pomodoroRepository: PomodoroRepository = PomodoroRepositoryImpl()
    lazy var statsRepository: StatsRepository = StatsRepositoryImpl()
    lazy var aiRepository: AIRepository = AIRepositoryImpl()
    lazy var socialRepository: SocialRepository = SocialRepositoryImpl()
    lazy var notificationRepository: NotificationRepository = NotificationRepositoryImpl()
    
    // ViewModels
    lazy var tasksViewModel: TasksViewModel = TasksViewModel(taskRepository: taskRepository)
    lazy var pomodoroViewModel: PomodoroViewModel = PomodoroViewModel(pomodoroRepository: pomodoroRepository)
    lazy var statsViewModel: StatsViewModel = StatsViewModel(statsRepository: statsRepository)
    lazy var aiViewModel: AIViewModel = AIViewModel(aiRepository: aiRepository)
    lazy var socialViewModel: SocialViewModel = SocialViewModel(socialRepository: socialRepository)
}
