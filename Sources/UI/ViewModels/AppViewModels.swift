import Foundation

@MainActor
class TasksViewModel: ObservableObject {
    @Published var tasks: [TaskListItem] = []
    @Published var isLoading = false
    @Published var error: String?
    
    private let taskRepository: TaskRepository
    
    init(taskRepository: TaskRepository) {
        self.taskRepository = taskRepository
    }
    
    func loadTasks() {
        isLoading = true
        Task {
            do {
                let items = try await taskRepository.getTaskListItems()
                self.tasks = items
                self.error = nil
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
    
    func addTask(title: String, description: String?, priority: TaskPriority, pomodoroMinutes: Int) {
        let task = RegularTask(
            id: UUID().uuidString,
            title: title,
            description: description,
            priority: priority,
            pomodoroMinutes: pomodoroMinutes,
            createdAt: Date(),
            lastUsedAt: nil,
            totalCompletedSessions: 0,
            archived: false,
            groupId: nil,
            repeatDays: []
        )
        
        Task {
            do {
                try await taskRepository.addRegularTask(task)
                loadTasks()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
    
    func deleteTask(id: String) {
        Task {
            do {
                try await taskRepository.deleteTask(id: id)
                loadTasks()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}

@MainActor
class PomodoroViewModel: ObservableObject {
    @Published var overview: PomodoroOverview?
    @Published var activeSession: PomodoroSession?
    @Published var isLoading = false
    @Published var error: String?
    @Published var remainingSeconds: Int = 0
    @Published var isRunning = false
    @Published var settings: PomodoroSettings = .shared
    @Published var phase: PomodoroPhase = .work
    private var completedWorkSessions = 0
    
    private let pomodoroRepository: PomodoroRepository
    private var timer: Timer?
    
    init(pomodoroRepository: PomodoroRepository) {
        self.pomodoroRepository = pomodoroRepository
        loadSettings()
    }

    private func handlePhaseCompletion() {
        // Ensure we operate on MainActor context for UI updates and async repo calls
        Task { @MainActor in
            // stop current timer to avoid reentrancy
            stopTimer()
            self.isRunning = false

            switch self.phase {
            case .work:
                // Finish server-side session if present
                if let session = self.activeSession {
                    do {
                        try await pomodoroRepository.completePomodoroSession(id: session.id)
                    } catch {
                        self.error = error.localizedDescription
                    }
                }
                self.activeSession = nil
                self.completedWorkSessions += 1
                // choose short or long break
                let isLong = (self.completedWorkSessions % max(1, self.settings.sessionsUntilLongBreak) == 0)
                self.phase = isLong ? .longBreak : .shortBreak
                self.remainingSeconds = Int(self.settings.breakDuration(isLongBreak: isLong))
                // auto start break?
                if self.settings.autoStartBreak {
                    self.isRunning = true
                    self.startTimer()
                }
                // refresh overview
                loadOverview()

            case .shortBreak, .longBreak:
                // break finished -> go to work
                self.phase = .work
                self.remainingSeconds = Int(self.settings.workDuration())
                if self.settings.autoStartSession {
                    // start a server-side work session
                    self.startSession(duration: self.settings.workDurationMinutes)
                } else {
                    self.isRunning = false
                }
            }
        }
    }
    
    func loadOverview() {
        isLoading = true
        Task {
            do {
                let overview = try await pomodoroRepository.getPomodoroOverview()
                self.overview = overview
                self.activeSession = overview.activeSession
                self.error = nil
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
    
    func toggleSession(duration: Int = 25) {
        if activeSession != nil && isRunning {
            pauseSession()
        } else if activeSession != nil && !isRunning {
            resumeSession()
        } else {
            startSession(duration: duration)
        }
    }
    
    func startSession(duration: Int = 25) {
        Task {
            do {
                let session = try await pomodoroRepository.startPomodoroSession(
                    taskId: nil,
                    taskType: nil,
                    duration: duration
                )
                self.activeSession = session
                self.remainingSeconds = max(1, session.durationSeconds)
                self.isRunning = true
                startTimer()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
    
    func pauseSession() {
        stopTimer()
        isRunning = false
    }
    
    func resumeSession() {
        guard activeSession != nil else { return }
        isRunning = true
        startTimer()
    }
    
    func completeSession() {
        guard let session = activeSession else { return }
        
        Task {
            do {
                try await pomodoroRepository.completePomodoroSession(id: session.id)
                stopTimer()
                self.activeSession = nil
                self.isRunning = false
                loadOverview()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
    
    func interruptSession() {
        guard let session = activeSession else { return }
        
        Task {
            do {
                try await pomodoroRepository.interruptPomodoroSession(id: session.id)
                stopTimer()
                self.activeSession = nil
                self.isRunning = false
                loadOverview()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
    
    func resetSession() {
        stopTimer()
        self.activeSession = nil
        self.remainingSeconds = 0
        self.isRunning = false
    }
    
    func updateSettings(_ newSettings: PomodoroSettings) {
        self.settings = newSettings
        saveSettings()
    }

    private func saveSettings() {
        if let data = try? JSONEncoder().encode(settings) {
            UserDefaults.standard.set(data, forKey: "pomodoro_settings_v1")
        }
    }

    private func loadSettings() {
        if let data = UserDefaults.standard.data(forKey: "pomodoro_settings_v1"),
           let s = try? JSONDecoder().decode(PomodoroSettings.self, from: data) {
            self.settings = s
        }
    }
    
    nonisolated private func startTimer() {
        let timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                guard let self = self, self.isRunning else { return }
                guard self.remainingSeconds > 0 else {
                    // finished current phase
                    self.handlePhaseCompletion()
                    return
                }
                self.remainingSeconds -= 1
            }
        }
        MainActor.assumeIsolated {
            self.timer = timer
        }
    }
    
    nonisolated private func stopTimer() {
        MainActor.assumeIsolated {
            self.timer?.invalidate()
            self.timer = nil
        }
    }
    
    deinit {
        stopTimer()
    }
}

@MainActor
class StatsViewModel: ObservableObject {
    @Published var overview: StatsOverview?
    @Published var isLoading = false
    @Published var error: String?
    
    private let statsRepository: StatsRepository
    
    init(statsRepository: StatsRepository) {
        self.statsRepository = statsRepository
    }
    
    func loadStats() {
        isLoading = true
        Task {
            do {
                let overview = try await statsRepository.getStatsOverview()
                self.overview = overview
                self.error = nil
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
}

@MainActor
class AIViewModel: ObservableObject {
    @Published var dashboard: AIDashboard?
    @Published var chatMessages: [AIChatMessage] = []
    @Published var isLoading = false
    @Published var error: String?
    @Published var inputText = ""
    
    private let aiRepository: AIRepository
    
    init(aiRepository: AIRepository) {
        self.aiRepository = aiRepository
    }
    
    func loadDashboard() {
        isLoading = true
        Task {
            do {
                let dashboard = try await aiRepository.getAIDashboard()
                self.dashboard = dashboard
                self.chatMessages = dashboard.chatMessages
                self.error = nil
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
    
    func sendMessage() {
        let content = inputText.trimmingCharacters(in: .whitespaces)
        guard !content.isEmpty else { return }
        
        inputText = ""
        
        Task {
            do {
                let message = try await aiRepository.sendAIChatMessage(content: content)
                self.chatMessages.append(message)
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}

@MainActor
class SocialViewModel: ObservableObject {
    @Published var hub: SocialHub?
    @Published var isLoading = false
    @Published var error: String?
    
    private let socialRepository: SocialRepository
    
    init(socialRepository: SocialRepository) {
        self.socialRepository = socialRepository
    }
    
    func loadHub() {
        isLoading = true
        Task {
            do {
                let hub = try await socialRepository.getSocialHub()
                self.hub = hub
                self.error = nil
            } catch {
                self.error = error.localizedDescription
            }
            self.isLoading = false
        }
    }
    
    func joinRoom(roomId: String) {
        Task {
            do {
                try await socialRepository.joinStudyRoom(roomId: roomId)
                loadHub()
            } catch {
                self.error = error.localizedDescription
            }
        }
    }
}
