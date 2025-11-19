import SwiftUI

#if os(iOS)
@main
struct FocusApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(ServiceContainer.shared.tasksViewModel)
                .environmentObject(ServiceContainer.shared.pomodoroViewModel)
                .environmentObject(ServiceContainer.shared.statsViewModel)
                .environmentObject(ServiceContainer.shared.aiViewModel)
                .environmentObject(ServiceContainer.shared.socialViewModel)
        }
    }
}

struct ContentView: View {
    @State private var selectedTab: TabSelection = .home
    
    enum TabSelection {
        case home, tasks, focus, stats, social, ai, settings
    }
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("首页", systemImage: "house.fill")
                }
                .tag(TabSelection.home)
            
            TasksView()
                .tabItem {
                    Label("任务", systemImage: "checkmark.circle.fill")
                }
                .tag(TabSelection.tasks)
            
            FocusView()
                .tabItem {
                    Label("专注", systemImage: "bolt.fill")
                }
                .tag(TabSelection.focus)
            
            StatsView()
                .tabItem {
                    Label("统计", systemImage: "chart.bar.fill")
                }
                .tag(TabSelection.stats)
            
            SocialView()
                .tabItem {
                    Label("社交", systemImage: "person.2.fill")
                }
                .tag(TabSelection.social)
            
            AIView()
                .tabItem {
                    Label("AI", systemImage: "sparkles")
                }
                .tag(TabSelection.ai)
            
            SettingsView()
                .tabItem {
                    Label("设置", systemImage: "gear")
                }
                .tag(TabSelection.settings)
        }
        .accentColor(.blue)
    }
}

#endif

#if DEBUG && os(iOS)
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
            .environmentObject(ServiceContainer.shared.tasksViewModel)
            .environmentObject(ServiceContainer.shared.pomodoroViewModel)
            .environmentObject(ServiceContainer.shared.statsViewModel)
            .environmentObject(ServiceContainer.shared.aiViewModel)
            .environmentObject(ServiceContainer.shared.socialViewModel)
    }
}
#endif
