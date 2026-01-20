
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
        "Stay calm in the currents.",
        "Every wave brings new opportunities.",
        "Trust the journey you're on.",
        "Small ripples create big changes.",
        "Dive deep into your potential.",
        "Flow with grace and purpose."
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
        let newEntry = DayEntry(
            date: Date(),
            thought: currentThought,
            focus: currentFocus,
            mood: currentMood,
            isFocusCompleted: false
        )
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
    
    // 🆕 НОВЫЕ МЕТОДЫ
    
    // ⭐ Избранное
    func toggleFavorite(for id: UUID) {
        if let index = history.firstIndex(where: { $0.id == id }) {
            history[index].favorited.toggle()
            saveHistory()
        }
    }
    
    // 💧 Трекер воды
    var todayWaterIntake: Int {
        let today = history.filter { Calendar.current.isDateInToday($0.date) }
        return today.first?.waterIntake ?? 0
    }
    
    func incrementWaterIntake() {
        let today = Date()
        if let index = history.firstIndex(where: { Calendar.current.isDateInToday($0.date) }) {
            history[index].waterIntake += 1
            saveHistory()
        } else {
            // Создать запись на сегодня, если её нет
            var newEntry = DayEntry(
                date: today,
                thought: currentThought.isEmpty ? sampleThoughts.randomElement() ?? "" : currentThought,
                focus: currentFocus,
                mood: currentMood,
                isFocusCompleted: false
            )
            newEntry.waterIntake = 1
            history.append(newEntry)
            saveHistory()
        }
    }
    
    // 📝 Заметки
    func addNotesToCurrentEntry(_ notes: String) {
        let today = Date()
        if let index = history.firstIndex(where: { Calendar.current.isDateInToday($0.date) }) {
            history[index].notes = notes
            saveHistory()
        } else {
            // Создать запись на сегодня, если её нет
            var newEntry = DayEntry(
                date: today,
                thought: currentThought.isEmpty ? sampleThoughts.randomElement() ?? "" : currentThought,
                focus: currentFocus,
                mood: currentMood,
                isFocusCompleted: false
            )
            newEntry.notes = notes
            history.append(newEntry)
            saveHistory()
        }
    }
    
    // 🙏 Благодарность
    func addGratitudeToCurrentEntry(_ gratitude: String) {
        let today = Date()
        if let index = history.firstIndex(where: { Calendar.current.isDateInToday($0.date) }) {
            history[index].gratitude = gratitude
            saveHistory()
        } else {
            // Создать запись на сегодня, если её нет
            var newEntry = DayEntry(
                date: today,
                thought: currentThought.isEmpty ? sampleThoughts.randomElement() ?? "" : currentThought,
                focus: currentFocus,
                mood: currentMood,
                isFocusCompleted: false
            )
            newEntry.gratitude = gratitude
            history.append(newEntry)
            saveHistory()
        }
    }
    
    // 🏷️ Теги
    func addTagsToCurrentEntry(_ tags: [String]) {
        let today = Date()
        if let index = history.firstIndex(where: { Calendar.current.isDateInToday($0.date) }) {
            history[index].tags = tags
            saveHistory()
        } else {
            // Создать запись на сегодня, если её нет
            var newEntry = DayEntry(
                date: today,
                thought: currentThought.isEmpty ? sampleThoughts.randomElement() ?? "" : currentThought,
                focus: currentFocus,
                mood: currentMood,
                isFocusCompleted: false
            )
            newEntry.tags = tags
            history.append(newEntry)
            saveHistory()
        }
    }
    
    // 💪 Трекер привычек
    func updateTodayHabits(exercise: Int, sleep: Int, productivity: Int, energy: Int) {
        let today = Date()
        if let index = history.firstIndex(where: { Calendar.current.isDateInToday($0.date) }) {
            history[index].exerciseMinutes = exercise
            history[index].sleepQuality = sleep
            history[index].productivity = productivity
            history[index].energyLevel = energy
            saveHistory()
        } else {
            // Создать запись на сегодня, если её нет
            var newEntry = DayEntry(
                date: today,
                thought: currentThought.isEmpty ? sampleThoughts.randomElement() ?? "" : currentThought,
                focus: currentFocus,
                mood: currentMood,
                isFocusCompleted: false
            )
            newEntry.exerciseMinutes = exercise
            newEntry.sleepQuality = sleep
            newEntry.productivity = productivity
            newEntry.energyLevel = energy
            history.append(newEntry)
            saveHistory()
        }
    }
    
    // 📊 Получить сегодняшние данные
    var todayEntry: DayEntry? {
        history.first(where: { Calendar.current.isDateInToday($0.date) })
    }
    
    // 🔄 Обновить текущую запись
    func updateCurrentEntry(notes: String? = nil, gratitude: String? = nil, tags: [String]? = nil) {
        let today = Date()
        if let index = history.firstIndex(where: { Calendar.current.isDateInToday($0.date) }) {
            if let notes = notes {
                history[index].notes = notes
            }
            if let gratitude = gratitude {
                history[index].gratitude = gratitude
            }
            if let tags = tags {
                history[index].tags = tags
            }
            saveHistory()
        }
    }
    
    // 📈 Статистика за период
    func entriesInLastDays(_ days: Int) -> [DayEntry] {
        let calendar = Calendar.current
        let daysAgo = calendar.date(byAdding: .day, value: -days, to: Date()) ?? Date()
        return history.filter { $0.date >= daysAgo }
    }
    
    // 🏆 Средние показатели
    var averageEnergyLevel: Double {
        let entries = history.filter { $0.energyLevel > 0 }
        guard !entries.isEmpty else { return 0 }
        let sum = entries.reduce(0) { $0 + $1.energyLevel }
        return Double(sum) / Double(entries.count)
    }
    
    var averageSleepQuality: Double {
        let entries = history.filter { $0.sleepQuality > 0 }
        guard !entries.isEmpty else { return 0 }
        let sum = entries.reduce(0) { $0 + $1.sleepQuality }
        return Double(sum) / Double(entries.count)
    }
    
    var averageProductivity: Double {
        let entries = history.filter { $0.productivity > 0 }
        guard !entries.isEmpty else { return 0 }
        let sum = entries.reduce(0) { $0 + $1.productivity }
        return Double(sum) / Double(entries.count)
    }
    
    // 💧 Общее количество воды
    var totalWaterIntake: Int {
        history.reduce(0) { $0 + $1.waterIntake }
    }
    
    // 💪 Общее время упражнений
    var totalExerciseMinutes: Int {
        history.reduce(0) { $0 + $1.exerciseMinutes }
    }
    
    // ⭐ Количество избранных записей
    var favoritedEntries: [DayEntry] {
        history.filter { $0.favorited }
    }
    
    // 🏷️ Все используемые теги
    var allTags: Set<String> {
        var tags = Set<String>()
        history.forEach { entry in
            tags.formUnion(entry.tags)
        }
        return tags
    }
    
    // 📊 Записи по тегу
    func entries(withTag tag: String) -> [DayEntry] {
        history.filter { $0.tags.contains(tag) }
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
