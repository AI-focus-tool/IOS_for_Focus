import SwiftUI

#if os(iOS)
struct TasksView: View {
    @EnvironmentObject var tasksVM: TasksViewModel
    @State private var showingAddTask = false
    @State private var newTaskTitle = ""
    @State private var newTaskDescription = ""
    @State private var selectedPriority: TaskPriority = .medium
    @State private var pomodoroMinutes = 25
        @State private var isRefreshing = false
    
    var body: some View {
        NavigationStack {
            VStack {
                if tasksVM.isLoading && tasksVM.tasks.isEmpty {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                } else if tasksVM.tasks.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "checkmark.circle")
                            .font(.system(size: 48))
                            .foregroundColor(.gray)
                        Text("没有任务")
                            .font(.headline)
                        Text("点击下方按钮创建第一个任务")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                } else {
                    List {
                        ForEach(tasksVM.tasks) { task in
                            TaskRowView(task: task)
                        }
                        .onDelete(perform: deleteTask)
                    }
                    .refreshable {
                        await refreshTasks()
                    }
                }
            }
            .navigationTitle("任务")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAddTask = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title3)
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskSheet(
                    isPresented: $showingAddTask,
                    tasksVM: tasksVM,
                    title: $newTaskTitle,
                    description: $newTaskDescription,
                    priority: $selectedPriority,
                    pomodoroMinutes: $pomodoroMinutes
                )
            }
        }
        .onAppear {
            tasksVM.loadTasks()
        }
    }
    
    private func deleteTask(at offsets: IndexSet) {
        for index in offsets {
            tasksVM.deleteTask(id: tasksVM.tasks[index].id)
        }
    }
    private func refreshTasks() async {
        // SwiftUI 会自动处理 @MainActor 和 @Published
        return await withCheckedContinuation { continuation in
            tasksVM.loadTasks()
            // 模拟异步操作完成
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                continuation.resume()
            }
        }
    }

}

struct TaskRowView: View {
    let task: TaskListItem
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.title)
                        .font(.headline)
                    if let info = task.formattedSecondaryInfo {
                        Text(info)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                Spacer()
                Label(task.priority.displayText, systemImage: "flag.fill")
                    .font(.caption)
                    .foregroundColor(priorityColor(task.priority))
            }
            
            if let description = task.description {
                Text(description)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(2)
            }
            
            HStack(spacing: 8) {
                Label("\(task.pomodoroMinutes)分钟", systemImage: "clock")
                    .font(.caption2)
                    .foregroundColor(.blue)
                
                if let pattern = task.repeatPatternText {
                    Label(pattern, systemImage: "repeat")
                        .font(.caption2)
                        .foregroundColor(.green)
                }
            }
        }
        .padding(.vertical, 4)
    }
    
    private func priorityColor(_ priority: TaskPriority) -> Color {
        switch priority {
        case .extremeHigh: return .red
        case .high: return .orange
        case .medium: return .yellow
        case .low: return .gray
        }
    }
}

struct AddTaskSheet: View {
    @Binding var isPresented: Bool
    let tasksVM: TasksViewModel
    @Binding var title: String
    @Binding var description: String
    @Binding var priority: TaskPriority
    @Binding var pomodoroMinutes: Int
    
    var body: some View {
        NavigationStack {
            Form {
                Section("任务信息") {
                    TextField("任务标题", text: $title)
                    TextField("任务描述", text: $description)
                }
                
                Section("设置") {
                    Picker("优先级", selection: $priority) {
                        ForEach(TaskPriority.allCases, id: \.self) { priority in
                            Text(priority.displayText).tag(priority)
                        }
                    }
                    
                    Stepper("番茄钟时长: \(pomodoroMinutes)分钟", value: $pomodoroMinutes, in: 1...120, step: 5)
                }
            }
            .navigationTitle("新增任务")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("取消") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .topBarTrailing) {
                    Button("保存") {
                        tasksVM.addTask(
                            title: title,
                            description: description.isEmpty ? nil : description,
                            priority: priority,
                            pomodoroMinutes: pomodoroMinutes
                        )
                        isPresented = false
                    }
                    .disabled(title.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
}

#endif

#if DEBUG && os(iOS)
struct TasksView_Previews: PreviewProvider {
    static var previews: some View {
        TasksView()
            .environmentObject(ServiceContainer.shared.tasksViewModel)
    }
}
#endif
