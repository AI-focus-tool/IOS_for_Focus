import SwiftUI

#if os(iOS)
struct SettingsView: View {
    @EnvironmentObject var pomodoroVM: PomodoroViewModel
    @State private var notificationEnabled = true
    @State private var soundEnabled = true
    @State private var darkModeEnabled = false
    
    var body: some View {
        NavigationStack {
            Form {
                Section("通知设置") {
                    Toggle("启用通知", isOn: $notificationEnabled)
                    Toggle("声音提醒", isOn: $soundEnabled)
                }
                
                Section("外观设置") {
                    Toggle("深色模式", isOn: $darkModeEnabled)
                }
                
                Section("番茄工作法") {
                    Stepper("工作时长: \(pomodoroVM.settings.workDurationMinutes)分钟", value: $pomodoroVM.settings.workDurationMinutes, in: 1...120, step: 5)
                    
                    Stepper("短休息: \(pomodoroVM.settings.breakDurationMinutes)分钟", value: $pomodoroVM.settings.breakDurationMinutes, in: 1...30, step: 1)
                    
                    Stepper("长休息: \(pomodoroVM.settings.longBreakDurationMinutes)分钟", value: $pomodoroVM.settings.longBreakDurationMinutes, in: 1...60, step: 5)
                    
                    Stepper("第\(pomodoroVM.settings.sessionsUntilLongBreak)个后长休息", value: $pomodoroVM.settings.sessionsUntilLongBreak, in: 1...10, step: 1)
                }
                
                Section("自动化") {
                    Toggle("休息后自动开始", isOn: $pomodoroVM.settings.autoStartBreak)
                    
                    Toggle("休息后自动开始工作", isOn: $pomodoroVM.settings.autoStartSession)
                }
                
                Section("关于应用") {
                    HStack {
                        Text("版本")
                        Spacer()
                        Text("1.0.0")
                            .foregroundColor(.gray)
                    }
                    
                    HStack {
                        Text("构建号")
                        Spacer()
                        Text("1")
                            .foregroundColor(.gray)
                    }
                    
                    Link(destination: URL(string: "https://github.com/AI-focus-tool")!) {
                        HStack {
                            Text("GitHub")
                            Spacer()
                            Image(systemName: "arrow.up.right")
                                .foregroundColor(.blue)
                        }
                    }
                }
                
                Section {
                    Button(role: .destructive, action: {}) {
                        Label("退出登录", systemImage: "arrow.right.square.fill")
                    }
                }
            }
            .navigationTitle("设置")
            .navigationBarTitleDisplayMode(.inline)
            .onChange(of: pomodoroVM.settings) { newSettings in
                pomodoroVM.updateSettings(newSettings)
            }
        }
    }
}

#endif

#if DEBUG && os(iOS)
struct SettingsView_Previews: PreviewProvider {
    static var previews: some View {
        SettingsView()
            .environmentObject(ServiceContainer.shared.pomodoroViewModel)
    }
}
#endif
