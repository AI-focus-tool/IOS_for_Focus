import SwiftUI

#if os(iOS)
struct StatsView: View {
    @EnvironmentObject var statsVM: StatsViewModel
    
    var body: some View {
        NavigationStack {
            VStack {
                if statsVM.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                } else if let overview = statsVM.overview {
                    ScrollView {
                        VStack(spacing: 16) {
                            // Today Stats
                            if let today = overview.today {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("今日统计")
                                        .font(.headline)
                                    
                                    HStack(spacing: 12) {
                                        StatCardView(
                                            title: "专注时长",
                                            value: "\(today.totalFocusMinutes)",
                                            unit: "分钟",
                                            icon: "clock.fill",
                                            color: .blue
                                        )
                                        
                                        StatCardView(
                                            title: "效率分",
                                            value: "\(today.efficiencyScore)",
                                            unit: "%",
                                            icon: "chart.bar.fill",
                                            color: .green
                                        )
                                    }
                                    
                                    HStack(spacing: 12) {
                                        StatCardView(
                                            title: "完成番茄",
                                            value: "\(today.completedSessions)",
                                            unit: "个",
                                            icon: "checkmark.circle.fill",
                                            color: .orange
                                        )
                                        
                                        StatCardView(
                                            title: "中断番茄",
                                            value: "\(today.interruptedSessions)",
                                            unit: "个",
                                            icon: "xmark.circle.fill",
                                            color: .red
                                        )
                                    }
                                }
                                .padding()
                                .background(Color.gray.opacity(0.05))
                                .cornerRadius(8)
                            }
                            
                            // Weekly Stats
                            if !overview.weekly.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text("本周统计")
                                        .font(.headline)
                                    
                                    HStack {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("总专注时长")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                            Text("\(overview.weeklyTotalMinutes)分")
                                                .font(.title3)
                                                .fontWeight(.semibold)
                                        }
                                        
                                        Spacer()
                                        
                                        VStack(alignment: .trailing, spacing: 4) {
                                            Text("日均专注")
                                                .font(.caption)
                                                .foregroundColor(.gray)
                                            Text("\(overview.weeklyAverageMinutes)分")
                                                .font(.title3)
                                                .fontWeight(.semibold)
                                        }
                                    }
                                    .padding()
                                    .background(Color.blue.opacity(0.1))
                                    .cornerRadius(8)
                                }
                                .padding()
                            }
                            
                            // Habit Completion
                            VStack(alignment: .leading, spacing: 12) {
                                Text("习惯完成率")
                                    .font(.headline)
                                
                                let rate = overview.habitCompletionRate
                                VStack {
                                    HStack {
                                        Text(String(format: "%.1f%%", rate * 100))
                                            .font(.headline)
                                        Spacer()
                                        Circle()
                                            .trim(from: 0, to: CGFloat(rate))
                                            .stroke(Color.green, lineWidth: 4)
                                            .frame(width: 60, height: 60)
                                    }
                                }
                                .padding()
                                .background(Color.green.opacity(0.1))
                                .cornerRadius(8)
                            }
                            .padding()
                        }
                        .padding()
                    }
                } else {
                    Text("暂无数据")
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                }
            }
            .navigationTitle("统计")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear {
            statsVM.loadStats()
        }
    }
}

struct StatCardView: View {
    let title: String
    let value: String
    let unit: String
    let icon: String
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Spacer()
            }
            
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)
            
            HStack(spacing: 2) {
                Text(value)
                    .font(.headline)
                    .foregroundColor(color)
                Text(unit)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(color.opacity(0.1))
        .cornerRadius(8)
    }
}

#endif

#if DEBUG && os(iOS)
struct StatsView_Previews: PreviewProvider {
    static var previews: some View {
        StatsView()
            .environmentObject(ServiceContainer.shared.statsViewModel)
    }
}
#endif
