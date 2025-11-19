import SwiftUI

#if os(iOS)
struct HomeView: View {
    @EnvironmentObject var pomodoroVM: PomodoroViewModel
    @State private var notificationsList: [ImportantNotification] = []
    
    var phaseLabel: String {
        switch pomodoroVM.phase {
        case .work: return "工作中"
        case .shortBreak: return "短休息"
        case .longBreak: return "长休息"
        }
    }
    
    var phaseColor: Color {
        switch pomodoroVM.phase {
        case .work: return .blue
        case .shortBreak: return .green
        case .longBreak: return .orange
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                // Header
                VStack(alignment: .leading) {
                    Text("今日概览")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    HStack(spacing: 16) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("专注时长")
                                .font(.caption)
                                .foregroundColor(.gray)
                            if let overview = pomodoroVM.overview {
                                Text(overview.focusHoursLabel)
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("完成番茄钟")
                                .font(.caption)
                                .foregroundColor(.gray)
                            if let overview = pomodoroVM.overview {
                                Text("\(overview.todaySummary.completedSessions) 个")
                                    .font(.title3)
                                    .fontWeight(.semibold)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Color.green.opacity(0.1))
                        .cornerRadius(8)
                    }
                }
                .padding()
                
                // Active Session Display
                if let session = pomodoroVM.activeSession {
                    VStack(spacing: 12) {
                        HStack {
                            Label(phaseLabel, systemImage: "timer")
                                .font(.caption)
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(phaseColor)
                                .cornerRadius(6)
                            
                            Spacer()
                            
                            let minutes = pomodoroVM.remainingSeconds / 60
                            let seconds = pomodoroVM.remainingSeconds % 60
                            Text(String(format: "%02d:%02d", minutes, seconds))
                                .font(.system(.title3, design: .monospaced))
                                .fontWeight(.semibold)
                                .foregroundColor(phaseColor)
                        }
                        
                        HStack(spacing: 12) {
                            Button(action: { pomodoroVM.toggleSession() }) {
                                Image(systemName: pomodoroVM.isRunning ? "pause.circle.fill" : "play.circle.fill")
                                    .font(.system(size: 24))
                            }
                            
                            Button(action: { pomodoroVM.interruptSession() }) {
                                Image(systemName: "xmark.circle.fill")
                                    .font(.system(size: 24))
                                    .foregroundColor(.red)
                            }
                            
                            Spacer()
                            
                            Button(action: { pomodoroVM.completeSession() }) {
                                Label("完成", systemImage: "checkmark.circle.fill")
                                    .font(.caption)
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(.green)
                                    .cornerRadius(6)
                            }
                        }
                    }
                    .padding()
                    .background(Color.gray.opacity(0.05))
                    .cornerRadius(8)
                    .padding()
                } else {
                    // Quick Actions
                    VStack(alignment: .leading) {
                        Text("快速操作")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        HStack(spacing: 12) {
                            Button(action: { pomodoroVM.startSession() }) {
                                Label("开始专注", systemImage: "play.circle.fill")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.blue)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                            
                            Button(action: {}) {
                                Label("新建任务", systemImage: "plus.circle.fill")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                // Notifications
                VStack(alignment: .leading) {
                    Text("通知")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    if notificationsList.isEmpty {
                        Text("暂无通知")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .padding()
                    } else {
                        VStack(spacing: 8) {
                            ForEach(notificationsList.prefix(3)) { notification in
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(notification.title)
                                        .font(.subheadline)
                                        .fontWeight(.semibold)
                                    Text(notification.content)
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                        .lineLimit(2)
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding()
                                .background(Color.gray.opacity(0.05))
                                .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                Spacer()
            }
            .navigationTitle("FocusFlow")
        }
        .onAppear {
            pomodoroVM.loadOverview()
        }
    }
}

#endif

#if DEBUG && os(iOS)
struct HomeView_Previews: PreviewProvider {
    static var previews: some View {
        HomeView()
            .environmentObject(ServiceContainer.shared.pomodoroViewModel)
    }
}
#endif
