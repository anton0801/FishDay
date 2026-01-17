
import SwiftUI
import Combine
import UserNotifications

class AppViewModel: ObservableObject {
    @Published var showSplash = true
    @Published var showOnboarding = false
    @Published var selectedTab = 0
    @Published var isFirstLaunch = UserDefaults.standard.bool(forKey: "isFirstLaunch") {
        didSet {
            UserDefaults.standard.set(isFirstLaunch, forKey: "isFirstLaunch")
        }
    }
    
    func completeSplash() {
        if !isFirstLaunch {
            showSplash = false
            showOnboarding = true
            isFirstLaunch = false
        } else {
            showSplash = false
        }
    }
    
    func completeOnboarding() {
        showOnboarding = false
        showSplash = false
    }
}

// MARK: - DayViewModel
class DayViewModel: ObservableObject {
    @AppStorage("lastDate") private var lastDateData: Data?
    @AppStorage("currentStreak") var currentStreak = 0
    @AppStorage("bestStreak") var bestStreak = 0
    @AppStorage("history") private var historyData: Data = Data()
    @Published var currentThought = ""
    @Published var currentFocus = ""
    @Published var currentMood: Int?
    @Published var currentFocusCompleted = false
    @Published var history: [DayEntry] = []
    
    private let sampleThoughts = [
        "Embrace the flow of the day.",
        "Find peace in small moments.",
        "Swim towards your goals.",
        "Let positivity guide you.",
        "Stay calm in the currents."
    ]
    
    init() {
        loadHistory()
    }
    
    private func loadHistory() {
        history = (try? JSONDecoder().decode([DayEntry].self, from: historyData)) ?? []
    }
    
    func saveHistory() {
        historyData = (try? JSONEncoder().encode(history)) ?? Data()
    }
    
    var lastDate: Date? {
        get {
            guard let data = lastDateData else { return nil }
            return try? JSONDecoder().decode(Date.self, from: data)
        }
        set {
            lastDateData = try? JSONEncoder().encode(newValue)
        }
    }
    
    func initializeDay() {
        let today = Calendar.current.startOfDay(for: Date())
        
        if lastDate == nil || !Calendar.current.isDate(today, equalTo: lastDate ?? Date(), toGranularity: .day) {
            currentThought = sampleThoughts.randomElement() ?? ""
            currentFocus = ""
            currentMood = nil
            currentFocusCompleted = false
            updateStreak(for: today)
            lastDate = today
        } else {
            loadTodayEntry()
        }
    }
    
    func loadTodayEntry() {
        guard let lastDate = lastDate else { return }
        if let todayEntry = history.first(where: { Calendar.current.isDate($0.date, inSameDayAs: lastDate) }) {
            currentThought = todayEntry.thought
            currentFocus = todayEntry.focus
            currentMood = todayEntry.mood
            currentFocusCompleted = todayEntry.isFocusCompleted
        }
    }
    
    func createNewEntry() {
        let newEntry = DayEntry(date: Date(), thought: currentThought, focus: currentFocus, mood: currentMood, isFocusCompleted: false)
        history.append(newEntry)
        saveHistory()
        
        currentThought = sampleThoughts.randomElement() ?? ""
        currentFocus = ""
        currentMood = nil
        currentFocusCompleted = false
    }
    
    func getRandomThought() {
        currentThought = sampleThoughts.randomElement() ?? ""
    }
    
    func setCustomThought(_ thought: String) {
        currentThought = thought
    }
    
    func toggleFocusCompleted(for id: UUID) {
        if let index = history.firstIndex(where: { $0.id == id }) {
            history[index].isFocusCompleted.toggle()
            saveHistory()
        }
    }
    
    func deleteEntry(at offsets: IndexSet) {
        history.remove(atOffsets: offsets)
        saveHistory()
    }
    
    func deleteEntryById(_ id: UUID) {
        history.removeAll { $0.id == id }
        saveHistory()
    }
    
    private func updateStreak(for today: Date) {
        if let last = lastDate, Calendar.current.isDate(today, equalTo: Calendar.current.date(byAdding: .day, value: 1, to: last) ?? Date(), toGranularity: .day) {
            currentStreak += 1
            if currentStreak > bestStreak {
                bestStreak = currentStreak
            }
        } else {
            currentStreak = 1
        }
    }
}

// MARK: - NotificationViewModel
class NotificationViewModel: ObservableObject {
    @AppStorage("reminderEnabled") var reminderEnabled = false
    @AppStorage("reminderTime") private var reminderTimeData: Data?
    @Published var reminderTime: Date = Date() {
        didSet {
            reminderTimeData = try? JSONEncoder().encode(reminderTime)
            if reminderEnabled {
                scheduleNotification()
            }
        }
    }
    
    init() {
        if let data = reminderTimeData, let decoded = try? JSONDecoder().decode(Date.self, from: data) {
            reminderTime = decoded
        }
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound]) { _, _ in }
    }
    
    func toggleReminder() {
        if reminderEnabled {
            scheduleNotification()
        } else {
            cancelNotification()
        }
    }
    
    private func scheduleNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Fish Day"
        content.body = "Time for your daily thought!"
        content.sound = UNNotificationSound.default
        let dateComponents = Calendar.current.dateComponents([.hour, .minute], from: reminderTime)
        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: "dailyReminder", content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request)
    }
    
    private func cancelNotification() {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ["dailyReminder"])
    }
}

// MARK: - SettingsViewModel
class SettingsViewModel: ObservableObject {
    func deleteAllContent(dayViewModel: DayViewModel) {
        dayViewModel.history = []
        dayViewModel.saveHistory()
        dayViewModel.currentThought = ""
        dayViewModel.currentFocus = ""
        dayViewModel.currentMood = nil
        dayViewModel.currentFocusCompleted = false
    }
}
