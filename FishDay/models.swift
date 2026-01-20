
import Foundation

// MARK: - DayEntry
struct DayEntry: Codable, Identifiable {
    var id = UUID()
    let date: Date
    var thought: String
    var focus: String
    var mood: Int?
    var isFocusCompleted: Bool
    
    // 🆕 НОВЫЕ ПОЛЯ
    var tags: [String] = []  // Теги для категоризации
    var notes: String = ""   // Дополнительные заметки
    var gratitude: String = "" // За что благодарен
    var energyLevel: Int = 3  // Уровень энергии 1-5
    var sleepQuality: Int = 3 // Качество сна 1-5
    var productivity: Int = 3 // Продуктивность 1-5
    var waterIntake: Int = 0  // Стаканов воды
    var exerciseMinutes: Int = 0 // Минут упражнений
    var favorited: Bool = false // Избранное
    var color: String = "blue" // Цвет записи
}

// MARK: - MoodLevel
enum MoodLevel: Int, CaseIterable {
    case terrible = 0
    case low
    case okay
    case good
    case great
    case amazing
    case euphoric
    
    var title: String {
        switch self {
        case .terrible: return "Terrible"
        case .low: return "Low"
        case .okay: return "Okay"
        case .good: return "Good"
        case .great: return "Great"
        case .amazing: return "Amazing"
        case .euphoric: return "Euphoric"
        }
    }
    
    var emoji: String {
        switch self {
        case .terrible: return "😢"
        case .low: return "😔"
        case .okay: return "😐"
        case .good: return "🙂"
        case .great: return "😄"
        case .amazing: return "😁"
        case .euphoric: return "🤩"
        }
    }
    
    var color: String {
        switch self {
        case .terrible: return "red"
        case .low: return "orange"
        case .okay: return "yellow"
        case .good: return "lightBlue"
        case .great: return "green"
        case .amazing: return "mint"
        case .euphoric: return "purple"
        }
    }
}

// MARK: - EnergyLevel
enum EnergyLevel: Int, CaseIterable {
    case exhausted = 1
    case tired
    case normal
    case energized
    case supercharged
    
    var title: String {
        switch self {
        case .exhausted: return "Exhausted"
        case .tired: return "Tired"
        case .normal: return "Normal"
        case .energized: return "Energized"
        case .supercharged: return "Supercharged"
        }
    }
    
    var emoji: String {
        switch self {
        case .exhausted: return "🔋"
        case .tired: return "🪫"
        case .normal: return "⚡"
        case .energized: return "⚡⚡"
        case .supercharged: return "⚡⚡⚡"
        }
    }
}

// MARK: - EntryTag
enum EntryTag: String, CaseIterable {
    case work = "Work"
    case personal = "Personal"
    case health = "Health"
    case fitness = "Fitness"
    case learning = "Learning"
    case social = "Social"
    case creative = "Creative"
    case mindfulness = "Mindfulness"
    case family = "Family"
    case hobby = "Hobby"
    
    var emoji: String {
        switch self {
        case .work: return "💼"
        case .personal: return "🌟"
        case .health: return "🏥"
        case .fitness: return "💪"
        case .learning: return "📚"
        case .social: return "👥"
        case .creative: return "🎨"
        case .mindfulness: return "🧘"
        case .family: return "👨‍👩‍👧‍👦"
        case .hobby: return "🎮"
        }
    }
}
