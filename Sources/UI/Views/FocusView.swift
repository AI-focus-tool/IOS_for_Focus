import SwiftUI

#if os(iOS)
struct FocusView: View {
    @EnvironmentObject var pomodoroVM: PomodoroViewModel
    @State private var selectedFocusDuration = 25
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                // Timer Display
                if let session = pomodoroVM.activeSession {
                    VStack(spacing: 16) {
                        ZStack {
                            Circle()
                                .stroke(Color.blue.opacity(0.1), lineWidth: 2)
                                .frame(width: 240, height: 240)
                            
                            Circle()
                                .trim(from: 0, to: CGFloat(pomodoroVM.remainingSeconds) / CGFloat(session.durationSeconds))
                                .stroke(Color.blue, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                                .frame(width: 240, height: 240)
                                .rotationEffect(.degrees(-90))
                                .animation(.linear(duration: 1), value: pomodoroVM.remainingSeconds)
                            
                            VStack(spacing: 8) {
                                let remaining = max(0, max(0, session.durationSeconds - pomodoroVM.remainingSeconds))
                                let minutes = remaining / 60
                                let seconds = remaining % 60
                                Text(String(format: "%02d:%02d", minutes, seconds))
                                    .font(.system(size: 56, weight: .bold, design: .monospaced))
                                    .foregroundColor(.blue)
                                Text("专注中...")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        HStack(spacing: 16) {
                            Button(action: { pomodoroVM.completeSession() }) {
                                Label("完成", systemImage: "checkmark.circle.fill")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.green)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                            
                            Button(action: { pomodoroVM.interruptSession() }) {
                                Label("中止", systemImage: "xmark.circle.fill")
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background(Color.red)
                                    .foregroundColor(.white)
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding()
                } else {
                    // Not in session
                    VStack(spacing: 24) {
                        VStack(spacing: 16) {
                            Text("选择专注时长")
                                .font(.headline)
                            
                            HStack(spacing: 12) {
                                ForEach([25, 45, 60], id: \.self) { duration in
                                    Button(action: { selectedFocusDuration = duration }) {
                                        Text("\(duration)分")
                                            .font(.subheadline)
                                            .fontWeight(.semibold)
                                            .frame(maxWidth: .infinity)
                                            .padding()
                                            .background(selectedFocusDuration == duration ? Color.blue : Color.gray.opacity(0.1))
                                            .foregroundColor(selectedFocusDuration == duration ? .white : .black)
                                            .cornerRadius(8)
                                    }
                                }
                            }
                        }
                        
                        Divider()
                        
                        VStack(spacing: 16) {
                            if let overview = pomodoroVM.overview {
                                HStack {
                                    VStack(alignment: .leading, spacing: 4) {
                                        Text("今日专注")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text(overview.focusHoursLabel)
                                            .font(.title3)
                                            .fontWeight(.semibold)
                                    }
                                    Spacer()
                                    VStack(alignment: .trailing, spacing: 4) {
                                        Text("完成番茄钟")
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                        Text("\(overview.todaySummary.completedSessions) 个")
                                            .font(.title3)
                                            .fontWeight(.semibold)
                                    }
                                }
                                .padding()
                                .background(Color.gray.opacity(0.05))
                                .cornerRadius(8)
                            }
                        }
                        
                        Button(action: { pomodoroVM.startSession(duration: selectedFocusDuration) }) {
                            Label("开始专注", systemImage: "play.circle.fill")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .font(.headline)
                                .cornerRadius(8)
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
            }
            .navigationTitle("专注模式")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            pomodoroVM.loadOverview()
        }
    }
}

#endif

#if DEBUG && os(iOS)
struct FocusView_Previews: PreviewProvider {
    static var previews: some View {
        FocusView()
            .environmentObject(ServiceContainer.shared.pomodoroViewModel)
    }
}
#endif
