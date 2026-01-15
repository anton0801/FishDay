
import Foundation

// MARK: - DayEntry
struct DayEntry: Codable, Identifiable {
    var id = UUID()
    let date: Date
    var thought: String
    var focus: String
    var mood: Int?
    var isFocusCompleted: Bool
}

// MARK: - MoodLevel
enum MoodLevel: Int, CaseIterable {
    case low = 0, okay, good, great
    
    var title: String {
        switch self {
        case .low: return "Low"
        case .okay: return "Okay"
        case .good: return "Good"
        case .great: return "Great"
        }
    }
    
    var emoji: String {
        switch self {
        case .low: return "😔"
        case .okay: return "😐"
        case .good: return "🙂"
        case .great: return "😄"
        }
    }
}
