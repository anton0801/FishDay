
import SwiftUI
import Combine

struct MainDayView: View {
    @ObservedObject var viewModel: DayViewModel
    @ObservedObject var notificationVM: NotificationViewModel
    @State private var opacity: Double = 0.0
    @State private var swimOffset: CGFloat = 0
    @State private var showThoughtMenu = false
    @State private var showCustomThought = false
    @State private var customThought = ""
    @State private var showMoodSheet = false
    @State private var showStreakSheet = false
    @State private var showReminderSheet = false
    
    // 🎉 НОВЫЙ ФУНКЦИОНАЛ
    @State private var fishRotation: Double = 0
    @State private var showConfetti = false
    @State private var showMotivationalQuote = false
    @State private var shakeAmount: CGFloat = 0
    
    // 🌟 ЕЩЁ БОЛЬШЕ НОВОГО ФУНКЦИОНАЛА
    @State private var showAchievement = false
    @State private var achievementText = ""
    @State private var currentTime = Date()
    @State private var showSecretFish = false
    @State private var fishTapCount = 0
    @State private var showEmojiRain = false
    @State private var bubbles: [Bubble] = []
    @State private var cardRotation: Double = 0
    
    // 🚀 МЕГА НОВЫЕ ФИЧИ
    @State private var showDailyChallenge = false
    @State private var showFireworks = false
    @State private var particleOffset: CGFloat = 0
    @State private var pulseEffect: CGFloat = 1.0
    @State private var showProgressRing = false
    @State private var dailyProgress: CGFloat = 0
    @State private var showQuickStats = false
    @State private var weatherEmoji = "☀️"
    @State private var cardGlowIntensity: CGFloat = 0.2
    
    // 🆕 ДОПОЛНИТЕЛЬНЫЕ НОВЫЕ ФИЧИ
    @State private var showJournalEntry = false
    @State private var showGratitudeSheet = false
    @State private var showHabitsTracker = false
    @State private var showTagSelector = false
    @State private var showNotesSheet = false
    @State private var breatheAnimating = false
    @State private var showQuickMoodPicker = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            // 🫧 Плавающие пузырьки на фоне
            ForEach(bubbles) { bubble in
                Circle()
                    .fill(Theme.mintGreen.opacity(0.1))
                    .frame(width: bubble.size, height: bubble.size)
                    .position(bubble.position)
                    .blur(radius: 2)
            }
            
            // ✨ Плавающие частицы
            ForEach(0..<20, id: \.self) { i in
                Circle()
                    .fill(Color.white.opacity(0.05))
                    .frame(width: 3, height: 3)
                    .offset(
                        x: sin(Double(i) + particleOffset) * 100,
                        y: cos(Double(i) + particleOffset) * 150
                    )
            }
            
            // 🎊 Конфетти эффект при создании записи
            if showConfetti {
                ConfettiView()
                    .allowsHitTesting(false)
            }
            
            // 🎆 Фейерверк эффект
            if showFireworks {
                FireworksView()
                    .allowsHitTesting(false)
            }
            
            // 🎈 Дождь из эмодзи
            if showEmojiRain {
                EmojiRainView()
                    .allowsHitTesting(false)
            }
            
            ScrollView {
                VStack(spacing: 24) {
                    // 🕐 Живые часы с приветствием и погодой
                    VStack(spacing: 4) {
                        HStack {
                            Text(greetingMessage)
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(Theme.secondaryText)
                            
                            Text(weatherEmoji)
                                .font(.system(size: 22))
                                .onTapGesture {
                                    cycleWeather()
                                }
                        }
                        
                        Text("Today")
                            .font(.system(size: 42, weight: .bold))
                            .foregroundColor(Theme.whiteText)
                            .scaleEffect(pulseEffect)
                        
                        Text(currentTime, style: .time)
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(Theme.blueAccent)
                    }
                    .padding(.top, 20)
                    
                    // 📊 Круг прогресса дня
                    if showProgressRing {
                        ZStack {
                            Circle()
                                .stroke(Theme.panelBlue, lineWidth: 12)
                                .frame(width: 80, height: 80)
                            
                            Circle()
                                .trim(from: 0, to: dailyProgress)
                                .stroke(
                                    LinearGradient(colors: [Theme.mintGreen, Theme.blueAccent], startPoint: .leading, endPoint: .trailing),
                                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                                )
                                .frame(width: 80, height: 80)
                                .rotationEffect(.degrees(-90))
                                .animation(.spring(), value: dailyProgress)
                            
                            Text("\(Int(dailyProgress * 100))%")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(Theme.whiteText)
                        }
                        .onTapGesture {
                            updateDailyProgress()
                        }
                    }
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(colors: [Theme.cardBackground, Theme.panelBlue], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .shadow(color: Theme.mintGreen.opacity(cardGlowIntensity), radius: 15)
                            .rotation3DEffect(.degrees(cardRotation), axis: (x: 0, y: 1, z: 0))
                        
                        VStack(spacing: 16) {
                            // 🐟 Улучшенная рыбка с секретным режимом
                            ZStack {
                                if showSecretFish {
                                    Text("🦈")
                                        .font(.system(size: 60))
                                        .transition(.scale.combined(with: .opacity))
                                } else {
                                    Text("🐟")
                                        .font(.system(size: 50))
                                }
                            }
                            .offset(x: swimOffset)
                            .rotationEffect(.degrees(fishRotation))
                            .onTapGesture {
                                fishTapCount += 1
                                
                                withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                                    fishRotation += 360
                                }
                                
                                // 🦈 Секретная акула после 5 тапов
                                if fishTapCount == 5 {
                                    withAnimation {
                                        showSecretFish = true
                                    }
                                    showAchievementNotification("🦈 Secret Unlocked: Shark Mode!")
                                    
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                        withAnimation {
                                            showSecretFish = false
                                        }
                                        fishTapCount = 0
                                    }
                                }
                                
                                let impactMed = UIImpactFeedbackGenerator(style: .medium)
                                impactMed.impactOccurred()
                            }
                            .onLongPressGesture(minimumDuration: 2.0) {
                                // 🎈 Долгое нажатие = дождь эмодзи
                                showEmojiRain = true
                                let impactHeavy = UIImpactFeedbackGenerator(style: .heavy)
                                impactHeavy.impactOccurred()
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    showEmojiRain = false
                                }
                            }
                            
                            Text(viewModel.currentThought)
                                .font(.system(size: 20, weight: .medium))
                                .foregroundColor(Theme.whiteText)
                                .multilineTextAlignment(.center)
                                .lineSpacing(8)
                                .padding(.horizontal, 20)
                            
                            Divider().background(Theme.secondaryText.opacity(0.3)).padding(.horizontal, 20)
                            
                            VStack(spacing: 12) {
                                HStack {
                                    Image(systemName: "target").foregroundColor(Theme.blueAccent)
                                    Text("Today's Focus").font(.system(size: 14, weight: .medium)).foregroundColor(Theme.secondaryText)
                                    
                                    Spacer()
                                    
                                    // 📊 Счётчик символов
                                    Text("\(viewModel.currentFocus.count)/100")
                                        .font(.system(size: 12))
                                        .foregroundColor(Theme.secondaryText)
                                }
                                
                                TextField("What's your focus today?", text: $viewModel.currentFocus)
                                    .font(.system(size: 16))
                                    .foregroundColor(Theme.whiteText)
                                    .padding(12)
                                    .background(Theme.panelBlue)
                                    .cornerRadius(10)
                                    .modifier(ShakeEffect(shakes: shakeAmount))
                                    .onChange(of: viewModel.currentFocus) { newValue in
                                        if newValue.count > 100 {
                                            viewModel.currentFocus = String(newValue.prefix(100))
                                        }
                                    }
                            }
                            .padding(.horizontal, 20)
                        }
                        .padding(.vertical, 24)
                    }
                    .frame(height: 320)
                    .opacity(opacity)
                    .gesture(
                        // 🎴 Свайп для переворота карточки
                        DragGesture()
                            .onEnded { value in
                                if abs(value.translation.width) > 100 {
                                    withAnimation(.spring()) {
                                        cardRotation = cardRotation == 0 ? 180 : 0
                                    }
                                }
                            }
                    )
                    
                    HStack(spacing: 12) {
                        Button(action: { showThoughtMenu = true }) {
                            HStack {
                                Image(systemName: "arrow.clockwise")
                                Text("New Thought")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Theme.whiteText)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Theme.blueAccent)
                            .cornerRadius(16)
                        }
                        .buttonStyle(PressableButtonStyle())
                        
                        Button(action: {
                            if viewModel.currentFocus.isEmpty {
                                withAnimation(.default) {
                                    shakeAmount += 1
                                }
                            } else {
                                viewModel.createNewEntry()
                                showConfetti = true
                                
                                // 🎆 Случайный шанс фейерверков (10%)
                                if Int.random(in: 1...10) == 1 {
                                    showFireworks = true
                                    DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                        showFireworks = false
                                    }
                                }
                                
                                // 🏆 Проверка достижений
                                checkAchievements()
                                updateDailyProgress()
                                
                                let impactMed = UIImpactFeedbackGenerator(style: .heavy)
                                impactMed.impactOccurred()
                                
                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                    showConfetti = false
                                }
                            }
                        }) {
                            Text("Create")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Theme.whiteText)
                                .frame(width: 100)
                                .padding()
                                .background(Theme.mintGreen)
                                .cornerRadius(16)
                        }
                        .buttonStyle(PressableButtonStyle())
                    }
                    
                    // 🎮 Быстрые действия с улучшенной анимацией
                    HStack(spacing: 16) {
                        Button(action: {
                            showMoodSheet = true
                            withAnimation(.spring()) {
                                cardGlowIntensity = 0.5
                            }
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                                withAnimation(.spring()) {
                                    cardGlowIntensity = 0.2
                                }
                            }
                        }) {
                            QuickActionCard(icon: "face.smiling", title: "Mood", value: viewModel.currentMood != nil ? MoodLevel(rawValue: viewModel.currentMood!)?.emoji ?? "?" : "?", color: Theme.blueAccent)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        
                        Button(action: { showStreakSheet = true }) {
                            QuickActionCard(icon: "flame.fill", title: "Streak", value: "\(viewModel.currentStreak)", color: Theme.mintGreen)
                        }
                        .buttonStyle(ScaleButtonStyle())
                        
                        Button(action: { showReminderSheet = true }) {
                            QuickActionCard(icon: "bell.fill", title: "Reminder", value: notificationVM.reminderEnabled ? "ON" : "OFF", color: Theme.lightBlue)
                        }
                        .buttonStyle(ScaleButtonStyle())
                    }
                    
                    // 🆕 НОВЫЕ ФУНКЦИИ - Дополнительные действия
                    VStack(spacing: 12) {
                        HStack(spacing: 12) {
                            // 📝 Заметки
                            Button(action: {
                                showNotesSheet = true
                            }) {
                                QuickFeatureButton(icon: "note.text", title: "Notes", color: .cyan)
                            }
                            .buttonStyle(ScaleButtonStyle())
                            
                            // 🙏 Благодарность
                            Button(action: {
                                showGratitudeSheet = true
                            }) {
                                QuickFeatureButton(icon: "heart.fill", title: "Gratitude", color: .pink)
                            }
                            .buttonStyle(ScaleButtonStyle())
                            
                            // 🏷️ Теги
                            Button(action: {
                                showTagSelector = true
                            }) {
                                QuickFeatureButton(icon: "tag.fill", title: "Tags", color: .purple)
                            }
                            .buttonStyle(ScaleButtonStyle())
                        }
                        
                        HStack(spacing: 12) {
                            // 💧 Трекер воды
                            Button(action: {
                                viewModel.incrementWaterIntake()
                                let impact = UIImpactFeedbackGenerator(style: .light)
                                impact.impactOccurred()
                            }) {
                                QuickFeatureButton(icon: "drop.fill", title: "Water: \(viewModel.todayWaterIntake)", color: .cyan)
                            }
                            .buttonStyle(ScaleButtonStyle())
                            
                            // 💪 Упражнения
                            Button(action: {
                                showHabitsTracker = true
                            }) {
                                QuickFeatureButton(icon: "figure.run", title: "Exercise", color: .orange)
                            }
                            .buttonStyle(ScaleButtonStyle())
                            
                            // ⚡ Энергия
                            Button(action: {
                                withAnimation {
                                    breatheAnimating.toggle()
                                }
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                                    breatheAnimating = false
                                }
                            }) {
                                QuickFeatureButton(icon: "bolt.fill", title: "Energy", color: .yellow)
                            }
                            .buttonStyle(ScaleButtonStyle())
                        }
                    }
                    
                    // 🌈 Кнопки функций
                    HStack(spacing: 12) {
                        // 💪 Мотивационная кнопка
                        Button(action: {
                            showMotivationalQuote = true
                            let impactMed = UIImpactFeedbackGenerator(style: .light)
                            impactMed.impactOccurred()
                        }) {
                            HStack {
                                Image(systemName: "sparkles")
                                Text("Get Motivated")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Theme.whiteText)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(colors: [Theme.mintGreen, Theme.blueAccent], startPoint: .leading, endPoint: .trailing)
                            )
                            .cornerRadius(16)
                        }
                        .buttonStyle(PressableButtonStyle())
                        
                        // 🎯 Дневной челлендж
                        Button(action: {
                            showDailyChallenge = true
                        }) {
                            HStack {
                                Image(systemName: "trophy.fill")
                                Text("Challenge")
                            }
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Theme.whiteText)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(colors: [.orange, .red], startPoint: .leading, endPoint: .trailing)
                            )
                            .cornerRadius(16)
                        }
                        .buttonStyle(PressableButtonStyle())
                    }
                    
                    // 📊 Быстрая статистика
                    Button(action: {
                        withAnimation {
                            showQuickStats.toggle()
                        }
                    }) {
                        HStack {
                            Image(systemName: "chart.bar.fill")
                            Text(showQuickStats ? "Hide Stats" : "Quick Stats")
                            Spacer()
                            Image(systemName: showQuickStats ? "chevron.up" : "chevron.down")
                        }
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .padding()
                        .background(Theme.panelBlue)
                        .cornerRadius(16)
                    }
                    
                    if showQuickStats {
                        QuickStatsView(viewModel: viewModel)
                            .transition(.move(edge: .top).combined(with: .opacity))
                    }
                    
                    if !viewModel.history.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Text("Recent Entries")
                                    .font(.system(size: 24, weight: .bold))
                                    .foregroundColor(Theme.whiteText)
                                
                                Spacer()
                                
                                // 📈 Статистика
                                HStack(spacing: 4) {
                                    Image(systemName: "list.bullet")
                                        .foregroundColor(Theme.blueAccent)
                                    Text("\(viewModel.history.count)")
                                        .font(.system(size: 14, weight: .bold))
                                        .foregroundColor(Theme.whiteText)
                                }
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Theme.panelBlue)
                                .cornerRadius(12)
                            }
                            
                            ForEach(viewModel.history.reversed().prefix(5)) { entry in
                                RecentEntryCard(entry: entry) {
                                    viewModel.toggleFocusCompleted(for: entry.id)
                                } onDelete: {
                                    viewModel.deleteEntryById(entry.id)
                                }
                            }
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 100)
            }
            
            // 🏆 Уведомление о достижении
            if showAchievement {
                VStack {
                    HStack {
                        Spacer()
                        AchievementBanner(text: achievementText)
                            .transition(.move(edge: .top).combined(with: .opacity))
                        Spacer()
                    }
                    .padding(.top, 50)
                    Spacer()
                }
            }
        }
        .onAppear {
            withAnimation(.easeIn(duration: 0.5)) { opacity = 1.0 }
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) {
                swimOffset = 10
                pulseEffect = 1.05
            }
            generateBubbles()
            updateDailyProgress()
            showProgressRing = true
        }
        .onReceive(timer) { _ in
            currentTime = Date()
            animateBubbles()
            withAnimation(.linear(duration: 5.0)) {
                particleOffset += 0.1
            }
        }
        .sheet(isPresented: $showThoughtMenu) {
            ThoughtMenuView(onRandomThought: {
                viewModel.getRandomThought()
                showThoughtMenu = false
            }, onWriteOwn: {
                showThoughtMenu = false
                showCustomThought = true
            }, onCancel: {
                showThoughtMenu = false
            })
        }
        .sheet(isPresented: $showCustomThought) {
            CustomThoughtView(customThought: $customThought) {
                viewModel.setCustomThought(customThought)
                customThought = ""
                showCustomThought = false
            }
        }
        .sheet(isPresented: $showMoodSheet) {
            MoodSelectionView(viewModel: viewModel)
        }
        .sheet(isPresented: $showStreakSheet) {
            StreakDetailView(viewModel: viewModel)
        }
        .sheet(isPresented: $showReminderSheet) {
            ReminderSettingsView(viewModel: notificationVM)
        }
        .sheet(isPresented: $showMotivationalQuote) {
            MotivationalQuoteView()
        }
        .sheet(isPresented: $showDailyChallenge) {
            DailyChallengeView()
        }
        .sheet(isPresented: $showNotesSheet) {
            NotesEntryView(viewModel: viewModel)
        }
        .sheet(isPresented: $showGratitudeSheet) {
            GratitudeEntryView(viewModel: viewModel)
        }
        .sheet(isPresented: $showTagSelector) {
            TagSelectorView(viewModel: viewModel)
        }
        .sheet(isPresented: $showHabitsTracker) {
            HabitsTrackerView(viewModel: viewModel)
        }
    }
    
    // 🌅 Приветствие в зависимости от времени
    var greetingMessage: String {
        let hour = Calendar.current.component(.hour, from: currentTime)
        switch hour {
        case 5..<12: return "Good Morning"
        case 12..<17: return "Good Afternoon"
        case 17..<21: return "Good Evening"
        default: return "Good Night"
        }
    }
    
    // 🌦 Циклический выбор погоды
    func cycleWeather() {
        let weathers = ["☀️", "⛅", "☁️", "🌧️", "⛈️", "🌈", "❄️", "🌙", "⭐"]
        if let currentIndex = weathers.firstIndex(of: weatherEmoji) {
            let nextIndex = (currentIndex + 1) % weathers.count
            withAnimation {
                weatherEmoji = weathers[nextIndex]
            }
        }
    }
    
    // 📊 Обновление прогресса дня
    func updateDailyProgress() {
        let entriesCount = viewModel.history.filter { Calendar.current.isDateInToday($0.date) }.count
        let targetEntries: CGFloat = 3
        dailyProgress = min(CGFloat(entriesCount) / targetEntries, 1.0)
    }
    
    // 🫧 Генерация пузырьков
    func generateBubbles() {
        for i in 0..<10 {
            let bubble = Bubble(
                id: i,
                size: CGFloat.random(in: 20...60),
                position: CGPoint(
                    x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                    y: UIScreen.main.bounds.height + 100
                )
            )
            bubbles.append(bubble)
        }
    }
    
    func animateBubbles() {
        for i in bubbles.indices {
            withAnimation(.linear(duration: Double.random(in: 15...25))) {
                bubbles[i].position.y = -100
            }
            
            if bubbles[i].position.y < -50 {
                bubbles[i].position = CGPoint(
                    x: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                    y: UIScreen.main.bounds.height + 100
                )
            }
        }
    }
    
    // 🏆 Проверка достижений
    func checkAchievements() {
        let count = viewModel.history.count
        
        if count == 1 {
            showAchievementNotification("🎉 First Entry! You're on fire!")
        } else if count == 7 {
            showAchievementNotification("🔥 Week Warrior! 7 days strong!")
        } else if count == 30 {
            showAchievementNotification("⭐ Month Master! 30 entries!")
        } else if count == 50 {
            showAchievementNotification("🌟 Half Century! 50 entries!")
        } else if count == 100 {
            showAchievementNotification("💎 Century Club! 100 entries!")
        } else if count == 365 {
            showAchievementNotification("🏆 Year Champion! 365 entries!")
        }
        
        if viewModel.currentStreak == 3 {
            showAchievementNotification("🔥 3 Day Streak! Building momentum!")
        } else if viewModel.currentStreak == 7 {
            showAchievementNotification("🔥 7 Day Streak! Unstoppable!")
        } else if viewModel.currentStreak == 14 {
            showAchievementNotification("⭐ 2 Week Streak! Amazing!")
        } else if viewModel.currentStreak == 30 {
            showAchievementNotification("🏆 30 Day Streak! Legend!")
        } else if viewModel.currentStreak == 100 {
            showAchievementNotification("💎 100 Day Streak! Incredible!")
        }
    }
    
    func showAchievementNotification(_ text: String) {
        achievementText = text
        withAnimation {
            showAchievement = true
        }
        
        let impactHeavy = UIImpactFeedbackGenerator(style: .heavy)
        impactHeavy.impactOccurred()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            withAnimation {
                showAchievement = false
            }
        }
    }
}

// 🎨 Быстрая кнопка функции
struct QuickFeatureButton: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
            
            Text(title)
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(Theme.whiteText)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 12)
        .background(Theme.cardBackground)
        .cornerRadius(12)
    }
}

// 📝 Заметки
struct NotesEntryView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: DayViewModel
    @State private var notes = ""
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Add Notes")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                TextEditor(text: $notes)
                    .foregroundColor(Theme.whiteText)
                    .padding()
                    .background(Theme.cardBackground)
                    .cornerRadius(16)
                    .frame(height: 300)
                    .padding(.horizontal, 20)
                
                Spacer()
                
                Button(action: {
                    viewModel.addNotesToCurrentEntry(notes)
                    dismiss()
                }) {
                    Text("Save Notes")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.mintGreen)
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// 🙏 Благодарность
struct GratitudeEntryView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: DayViewModel
    @State private var gratitude = ""
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("🙏")
                    .font(.system(size: 60))
                    .padding(.top, 40)
                
                Text("What are you grateful for?")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                
                TextEditor(text: $gratitude)
                    .foregroundColor(Theme.whiteText)
                    .padding()
                    .background(Theme.cardBackground)
                    .cornerRadius(16)
                    .frame(height: 200)
                    .padding(.horizontal, 20)
                
                Spacer()
                
                Button(action: {
                    viewModel.addGratitudeToCurrentEntry(gratitude)
                    dismiss()
                }) {
                    Text("Save")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(colors: [.pink, .purple], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// 🏷️ Выбор тегов
struct TagSelectorView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: DayViewModel
    @State private var selectedTags: Set<String> = []
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Select Tags")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 100))], spacing: 12) {
                        ForEach(EntryTag.allCases, id: \.rawValue) { tag in
                            Button(action: {
                                if selectedTags.contains(tag.rawValue) {
                                    selectedTags.remove(tag.rawValue)
                                } else {
                                    selectedTags.insert(tag.rawValue)
                                }
                            }) {
                                VStack(spacing: 4) {
                                    Text(tag.emoji)
                                        .font(.system(size: 30))
                                    Text(tag.rawValue)
                                        .font(.system(size: 12, weight: .semibold))
                                        .foregroundColor(Theme.whiteText)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 12)
                                .background(selectedTags.contains(tag.rawValue) ? Theme.blueAccent : Theme.cardBackground)
                                .cornerRadius(12)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                }
                
                Button(action: {
                    viewModel.addTagsToCurrentEntry(Array(selectedTags))
                    dismiss()
                }) {
                    Text("Save Tags")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.mintGreen)
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// 💪 Трекер привычек
struct HabitsTrackerView: View {
    @Environment(\.dismiss) var dismiss
    @ObservedObject var viewModel: DayViewModel
    @State private var exerciseMinutes = 0
    @State private var sleepQuality = 3
    @State private var productivity = 3
    @State private var energyLevel = 3
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 24) {
                Text("Track Your Day")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                VStack(spacing: 20) {
                    // Упражнения
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Image(systemName: "figure.run")
                                .foregroundColor(.orange)
                            Text("Exercise (minutes)")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Theme.whiteText)
                        }
                        
                        Stepper("\(exerciseMinutes) min", value: $exerciseMinutes, in: 0...300, step: 5)
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(12)
                            .foregroundColor(Theme.whiteText)
                    }
                    
                    // Качество сна
                    RatingSlider(icon: "bed.double.fill", title: "Sleep Quality", value: $sleepQuality, color: .purple)
                    
                    // Продуктивность
                    RatingSlider(icon: "chart.bar.fill", title: "Productivity", value: $productivity, color: .green)
                    
                    // Уровень энергии
                    RatingSlider(icon: "bolt.fill", title: "Energy Level", value: $energyLevel, color: .yellow)
                }
                .padding(.horizontal, 20)
                
                Spacer()
                
                Button(action: {
                    viewModel.updateTodayHabits(
                        exercise: exerciseMinutes,
                        sleep: sleepQuality,
                        productivity: productivity,
                        energy: energyLevel
                    )
                    dismiss()
                }) {
                    Text("Save")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.mintGreen)
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// 📊 Слайдер рейтинга
struct RatingSlider: View {
    let icon: String
    let title: String
    @Binding var value: Int
    let color: Color
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Theme.whiteText)
                
                Spacer()
                
                Text("\(value)/5")
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(color)
            }
            
            Slider(value: Binding(
                get: { Double(value) },
                set: { value = Int($0) }
            ), in: 1...5, step: 1)
                .tint(color)
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(12)
    }
}

// Остальной код (QuickStatsView, StatCard, DailyChallengeView и т.д.) остается без изменений...

// 📊 Быстрая статистика
struct QuickStatsView: View {
    @ObservedObject var viewModel: DayViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                StatCard(icon: "calendar", title: "This Week", value: "\(weekEntries)", color: Theme.blueAccent)
                StatCard(icon: "chart.line.uptrend.xyaxis", title: "This Month", value: "\(monthEntries)", color: Theme.mintGreen)
            }
            
            HStack(spacing: 16) {
                StatCard(icon: "list.bullet", title: "Total", value: "\(viewModel.history.count)", color: .green)
                StatCard(icon: "flame.fill", title: "Best Streak", value: "\(viewModel.currentStreak)", color: .orange)
            }
        }
    }
    
    var weekEntries: Int {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        return viewModel.history.filter { $0.date >= weekAgo }.count
    }
    
    var monthEntries: Int {
        let calendar = Calendar.current
        let monthAgo = calendar.date(byAdding: .day, value: -30, to: Date())!
        return viewModel.history.filter { $0.date >= monthAgo }.count
    }
}

struct StatCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.system(size: 24))
                .foregroundColor(color)
            
            Text(value)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(Theme.whiteText)
            
            Text(title)
                .font(.system(size: 12))
                .foregroundColor(Theme.secondaryText)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Theme.panelBlue)
        .cornerRadius(16)
    }
}

// 🎯 Дневной челлендж
struct DailyChallengeView: View {
    @Environment(\.dismiss) var dismiss
    @State private var selectedChallenge: String = ""
    
    let challenges = [
        "🧘 Meditate for 5 minutes",
        "💧 Drink 8 glasses of water",
        "📚 Read for 30 minutes",
        "🚶 Take 10,000 steps",
        "🎨 Do something creative",
        "📱 No phone for 1 hour",
        "💪 Exercise for 20 minutes",
        "🙏 Write 3 things you're grateful for",
        "🌅 Wake up at sunrise",
        "😴 Sleep 8 hours tonight"
    ]
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 30) {
                Text("Daily Challenge")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                Text(selectedChallenge.isEmpty ? "Tap to get your challenge!" : selectedChallenge)
                    .font(.system(size: 24, weight: .medium))
                    .foregroundColor(Theme.whiteText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .frame(height: 200)
                
                Button(action: {
                    selectedChallenge = challenges.randomElement()!
                    let impactMed = UIImpactFeedbackGenerator(style: .medium)
                    impactMed.impactOccurred()
                }) {
                    Text("Get Challenge")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            LinearGradient(colors: [.orange, .red], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(16)
                        .padding(.horizontal, 40)
                }
                
                Spacer()
                
                Button(action: {
                    dismiss()
                }) {
                    Text("Close")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.panelBlue)
                        .cornerRadius(16)
                        .padding(.horizontal, 40)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// 🎆 Фейерверк эффект
struct FireworksView: View {
    @State private var fireworks: [FireworkParticle] = []
    
    var body: some View {
        ZStack {
            ForEach(fireworks) { firework in
                Circle()
                    .fill(firework.color)
                    .frame(width: firework.size, height: firework.size)
                    .position(firework.position)
                    .opacity(firework.opacity)
            }
        }
        .onAppear {
            generateFireworks()
        }
    }
    
    func generateFireworks() {
        let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple, .pink]
        
        for burst in 0..<5 {
            let centerX = CGFloat.random(in: 50...UIScreen.main.bounds.width - 50)
            let centerY = CGFloat.random(in: 50...UIScreen.main.bounds.height / 2)
            
            for i in 0..<30 {
                let angle = Double(i) * (360.0 / 30.0) * .pi / 180.0
                let radius: CGFloat = 100
                
                let particle = FireworkParticle(
                    id: burst * 100 + i,
                    position: CGPoint(x: centerX, y: centerY),
                    color: colors.randomElement()!,
                    size: CGFloat.random(in: 4...8),
                    opacity: 1.0
                )
                
                fireworks.append(particle)
                
                let delay = Double(burst) * 0.5
                
                withAnimation(.easeOut(duration: 1.5).delay(delay)) {
                    if let index = fireworks.firstIndex(where: { $0.id == particle.id }) {
                        fireworks[index].position.x += cos(angle) * radius
                        fireworks[index].position.y += sin(angle) * radius
                        fireworks[index].opacity = 0
                    }
                }
            }
        }
    }
}

struct FireworkParticle: Identifiable {
    let id: Int
    var position: CGPoint
    let color: Color
    let size: CGFloat
    var opacity: Double
}

// 🫧 Пузырёк
struct Bubble: Identifiable {
    let id: Int
    let size: CGFloat
    var position: CGPoint
}

// 🏆 Баннер достижения
struct AchievementBanner: View {
    let text: String
    
    var body: some View {
        HStack {
            Text(text)
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(Theme.whiteText)
                .padding()
        }
        .background(
            LinearGradient(colors: [Theme.mintGreen, Theme.blueAccent], startPoint: .leading, endPoint: .trailing)
        )
        .cornerRadius(12)
        .shadow(radius: 10)
        .padding(.horizontal, 20)
    }
}

// 🎊 Конфетти эффект
struct ConfettiView: View {
    @State private var confettiPieces: [ConfettiPiece] = []
    
    var body: some View {
        ZStack {
            ForEach(confettiPieces) { piece in
                Text(piece.emoji)
                    .font(.system(size: 30))
                    .position(piece.position)
                    .opacity(piece.opacity)
            }
        }
        .onAppear {
            generateConfetti()
        }
    }
    
    func generateConfetti() {
        let emojis = ["🎉", "⭐", "✨", "🎊", "💫", "🌟"]
        
        for i in 0..<30 {
            let randomX = CGFloat.random(in: 0...UIScreen.main.bounds.width)
            let randomDelay = Double.random(in: 0...0.5)
            
            let piece = ConfettiPiece(
                id: i,
                emoji: emojis.randomElement()!,
                position: CGPoint(x: randomX, y: -50),
                opacity: 1.0
            )
            
            confettiPieces.append(piece)
            
            withAnimation(.easeIn(duration: 2.0).delay(randomDelay)) {
                if let index = confettiPieces.firstIndex(where: { $0.id == i }) {
                    confettiPieces[index].position.y = UIScreen.main.bounds.height + 50
                    confettiPieces[index].opacity = 0
                }
            }
        }
    }
}

struct ConfettiPiece: Identifiable {
    let id: Int
    let emoji: String
    var position: CGPoint
    var opacity: Double
}

// 🎈 Дождь из эмодзи
struct EmojiRainView: View {
    @State private var emojiPieces: [EmojiPiece] = []
    
    var body: some View {
        ZStack {
            ForEach(emojiPieces) { piece in
                Text(piece.emoji)
                    .font(.system(size: piece.size))
                    .position(piece.position)
                    .rotationEffect(.degrees(piece.rotation))
            }
        }
        .onAppear {
            generateEmojiRain()
        }
    }
    
    func generateEmojiRain() {
        let emojis = ["🐟", "🐠", "🐡", "🦈", "🐙", "🦑", "🐚", "⭐", "💙"]
        
        for i in 0..<40 {
            let randomX = CGFloat.random(in: 0...UIScreen.main.bounds.width)
            let randomDelay = Double.random(in: 0...1.0)
            
            let piece = EmojiPiece(
                id: i,
                emoji: emojis.randomElement()!,
                position: CGPoint(x: randomX, y: -50),
                size: CGFloat.random(in: 20...40),
                rotation: Double.random(in: 0...360)
            )
            
            emojiPieces.append(piece)
            
            withAnimation(.easeIn(duration: 3.0).delay(randomDelay)) {
                if let index = emojiPieces.firstIndex(where: { $0.id == i }) {
                    emojiPieces[index].position.y = UIScreen.main.bounds.height + 50
                }
            }
        }
    }
}

struct EmojiPiece: Identifiable {
    let id: Int
    let emoji: String
    var position: CGPoint
    let size: CGFloat
    let rotation: Double
}

// 🤝 Эффект тряски
struct ShakeEffect: GeometryEffect {
    var shakes: CGFloat
    
    var animatableData: CGFloat {
        get { shakes }
        set { shakes = newValue }
    }
    
    func effectValue(size: CGSize) -> ProjectionTransform {
        ProjectionTransform(CGAffineTransform(translationX: 10 * sin(shakes * .pi * 2), y: 0))
    }
}

// 🎯 Стиль кнопки с нажатием
struct PressableButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(.spring(response: 0.3), value: configuration.isPressed)
    }
}

// 📐 Стиль кнопки с масштабированием
struct ScaleButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.9 : 1.0)
            .animation(.spring(response: 0.2), value: configuration.isPressed)
    }
}

// 💪 Мотивационные цитаты
struct MotivationalQuoteView: View {
    @Environment(\.dismiss) var dismiss
    
    let quotes = [
        "Small steps every day lead to big changes 🚀",
        "You're doing better than you think! 💪",
        "Progress, not perfection ✨",
        "Keep swimming, keep growing 🐟",
        "Today is a fresh start 🌅",
        "Believe in yourself 🌟",
        "One day at a time 🎯",
        "You are capable of amazing things 💫",
        "Every day is a new opportunity 🌄",
        "Stay positive, work hard, make it happen 🎉"
    ]
    
    @State private var currentQuote = ""
    @State private var scale: CGFloat = 0.8
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 30) {
                Spacer()
                
                Text(currentQuote)
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
                    .scaleEffect(scale)
                
                Spacer()
                
                Button(action: {
                    dismiss()
                }) {
                    Text("Close")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.mintGreen)
                        .cornerRadius(16)
                        .padding(.horizontal, 40)
                }
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            currentQuote = quotes.randomElement() ?? quotes[0]
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                scale = 1.0
            }
        }
    }
}
