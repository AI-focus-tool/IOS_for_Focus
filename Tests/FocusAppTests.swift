import XCTest
@testable import FocusApp

class TasksViewModelTests: XCTestCase {
    var sut: TasksViewModel!
    var mockRepository: MockTaskRepository!
    
    override func setUp() {
        super.setUp()
        mockRepository = MockTaskRepository()
        sut = TasksViewModel(taskRepository: mockRepository)
    }
    
    override func tearDown() {
        sut = nil
        mockRepository = nil
        super.tearDown()
    }
    
    func testLoadTasksSuccess() async {
        // Given
        let expectedTasks = [
            TaskListItem(
                id: "1",
                title: "Test Task",
                description: "Test",
                category: .regular,
                priority: .medium,
                pomodoroMinutes: 25,
                formattedSecondaryInfo: nil,
                groupId: nil,
                groupName: nil,
                groupColor: nil,
                groupIcon: nil,
                repeatDays: [],
                scheduleDate: nil,
                isCompleted: false,
                subtasks: []
            )
        ]
        mockRepository.mockTasks = expectedTasks
        
        // When
        sut.loadTasks()
        
        // Then
        XCTAssertEqual(sut.tasks.count, 1)
        XCTAssertEqual(sut.tasks[0].title, "Test Task")
    }
    
    func testAddTaskSuccess() async {
        // When
        sut.addTask(title: "New Task", description: nil, priority: .high, pomodoroMinutes: 30)
        
        // Then - 应该调用仓库添加任务
        XCTAssertTrue(mockRepository.addTaskCalled)
    }
}

class PomodoroViewModelTests: XCTestCase {
    var sut: PomodoroViewModel!
    var mockRepository: MockPomodoroRepository!
    
    override func setUp() {
        super.setUp()
        mockRepository = MockPomodoroRepository()
        sut = PomodoroViewModel(pomodoroRepository: mockRepository)
    }
    
    func testStartSessionSuccess() async {
        // When
        await sut.startSession(duration: 25)
        
        // Then
        XCTAssertNotNil(sut.activeSession)
        XCTAssertEqual(sut.elapsedSeconds, 0)
    }
    
    func testCompleteSessionSuccess() async {
        // Given
        await sut.startSession(duration: 25)
        let sessionId = sut.activeSession?.id
        
        // When
        sut.completeSession()
        
        // Then
        XCTAssertNil(sut.activeSession)
        XCTAssertTrue(mockRepository.completeSessionCalled)
    }
}

// MARK: - Mock Repository

class MockTaskRepository: TaskRepository {
    var mockTasks: [TaskListItem] = []
    var addTaskCalled = false
    
    func getAllTasks() async throws -> TasksOverview {
        TasksOverview(regularTasks: [], scheduleEvents: [], longTermHabits: [])
    }
    
    func getTaskListItems() async throws -> [TaskListItem] {
        return mockTasks
    }
    
    func addRegularTask(_ task: RegularTask) async throws {
        addTaskCalled = true
    }
    
    func updateRegularTask(_ task: RegularTask) async throws {
    }
    
    func deleteTask(id: String) async throws {
    }
    
    func addScheduleEvent(_ event: ScheduleEvent) async throws {
    }
    
    func updateScheduleEvent(_ event: ScheduleEvent) async throws {
    }
    
    func addLongTermHabit(_ habit: LongTermHabit) async throws {
    }
    
    func updateLongTermHabit(_ habit: LongTermHabit) async throws {
    }
}

class MockPomodoroRepository: PomodoroRepository {
    var completeSessionCalled = false
    
    func getPomodoroOverview() async throws -> PomodoroOverview {
        let today = PomodoroDailySummary(
            dateLabel: "Today",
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
        return PomodoroSession(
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
    }
    
    func completePomodoroSession(id: String) async throws {
        completeSessionCalled = true
    }
    
    func interruptPomodoroSession(id: String) async throws {
    }
    
    func getPomodoroSessions(forDate date: Date) async throws -> [PomodoroSession] {
        return []
    }
}
