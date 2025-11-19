import Foundation
import SwiftUI

// MARK: - Color Extensions (cross-platform using SwiftUI Color)

extension Color {
    static let appBlue = Color(red: 0/255, green: 122/255, blue: 255/255)
    static let appGreen = Color(red: 52/255, green: 211/255, blue: 153/255)
    static let appRed = Color(red: 239/255, green: 68/255, blue: 68/255)
    static let appOrange = Color(red: 251/255, green: 146/255, blue: 60/255)
}

// MARK: - Date Extensions

extension Date {
    func formatted(with format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
    
    var startOfDay: Date {
        Calendar.current.startOfDay(for: self)
    }
    
    var endOfDay: Date {
        var components = DateComponents()
        components.day = 1
        components.second = -1
        return Calendar.current.date(byAdding: components, to: startOfDay) ?? self
    }
    
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }
    
    var isYesterday: Bool {
        Calendar.current.isDateInYesterday(self)
    }
}

// MARK: - TimeInterval Extensions

extension TimeInterval {
    var hoursMinutesSeconds: (hours: Int, minutes: Int, seconds: Int) {
        let totalSeconds = Int(self)
        let hours = totalSeconds / 3600
        let minutes = (totalSeconds % 3600) / 60
        let seconds = totalSeconds % 60
        return (hours, minutes, seconds)
    }
    
    var formatted: String {
        let (h, m, s) = hoursMinutesSeconds
        if h > 0 {
            return String(format: "%d:%02d:%02d", h, m, s)
        } else {
            return String(format: "%02d:%02d", m, s)
        }
    }
}

// MARK: - Array Extensions

extension Array {
    subscript(safe index: Int) -> Element? {
        guard index >= 0 && index < count else { return nil }
        return self[index]
    }
}
