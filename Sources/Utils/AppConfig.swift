// MARK: - App Configuration
import Foundation
import CoreGraphics

struct AppConfig {
    static let appName = "AI Focus Tool"
    static let appVersion = "1.0.0"
    static let buildNumber = "1"
    static let minimumOSVersion = "15.0"
    
    // Pomodoro Configuration
    struct Pomodoro {
        static let defaultFocusDuration = 25 // minutes
        static let defaultBreakDuration = 5  // minutes
        static let defaultLongBreakDuration = 15 // minutes
        static let longBreakInterval = 4 // after 4 pomodoros
    }
    
    // UI Configuration
    struct UI {
        static let cornerRadius: CGFloat = 12
        static let padding: CGFloat = 16
        static let smallPadding: CGFloat = 8
    }
    
    // API Configuration
    struct API {
        static let baseURL = "https://api.focusapp.com"
        static let timeoutInterval: TimeInterval = 30
    }
}
