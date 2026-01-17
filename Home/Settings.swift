
import SwiftUI

struct SettingsView: View {
    @ObservedObject var viewModel: SettingsViewModel
    @ObservedObject var dayVM: DayViewModel
    @State private var showDeleteAlert = false
    @State private var showResetStreakAlert = false
    @State private var showAboutSheet = false
    @State private var hapticEnabled = true
    @State private var animationsEnabled = true
    @State private var showTips = false
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 20) {
                // 🎨 Красивый заголовок
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Settings")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(Theme.whiteText)
                        Text("Customize your experience")
                            .font(.system(size: 14))
                            .foregroundColor(Theme.secondaryText)
                    }
                    Spacer()
                    
                    // 🐟 Анимированная иконка
                    Text("⚙️")
                        .font(.system(size: 40))
                        .rotationEffect(.degrees(animationsEnabled ? 360 : 0))
                        .animation(.linear(duration: 2.0).repeatForever(autoreverses: false), value: animationsEnabled)
                }
                .padding(.horizontal, 20)
                .padding(.top, 40)
                
                ScrollView {
                    VStack(spacing: 24) {
                        
                        // 📊 Статистика раздел
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(icon: "chart.bar.fill", title: "Statistics", color: Theme.mintGreen)
                            
                            HStack(spacing: 12) {
                                StatsCard(
                                    title: "Total Entries",
                                    value: "\(dayVM.history.count)",
                                    icon: "doc.text.fill",
                                    color: Theme.blueAccent
                                )
                                
                                StatsCard(
                                    title: "Current Streak",
                                    value: "\(dayVM.currentStreak)",
                                    icon: "flame.fill",
                                    color: .orange
                                )
                            }
                            
                            HStack(spacing: 12) {
                                StatsCard(
                                    title: "This Week",
                                    value: "\(weekEntries)",
                                    icon: "calendar",
                                    color: Theme.lightBlue
                                )
                                
                                StatsCard(
                                    title: "This Month",
                                    value: "\(monthEntries)",
                                    icon: "calendar.badge.clock",
                                    color: .purple
                                )
                            }
                        }
                        
                        // 🎨 Персонализация
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(icon: "paintbrush.fill", title: "Personalization", color: .pink)
                            
                            SettingToggle(
                                icon: "hand.tap.fill",
                                title: "Haptic Feedback",
                                description: "Feel vibrations on interactions",
                                isOn: $hapticEnabled,
                                color: Theme.mintGreen
                            )
                            
                            SettingToggle(
                                icon: "sparkles",
                                title: "Animations",
                                description: "Enable smooth animations",
                                isOn: $animationsEnabled,
                                color: Theme.blueAccent
                            )
                            
                            SettingToggle(
                                icon: "lightbulb.fill",
                                title: "Show Tips",
                                description: "Display helpful tips",
                                isOn: $showTips,
                                color: .yellow
                            )
                        }
                        
                        // 💾 Данные
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(icon: "externaldrive.fill", title: "Data Management", color: Theme.lightBlue)
                            
                            Button(action: {
                                showResetStreakAlert = true
                            }) {
                                HStack {
                                    Image(systemName: "arrow.counterclockwise")
                                        .foregroundColor(.orange)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Reset Streak")
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(.orange)
                                        Text("Start your streak over")
                                            .font(.system(size: 12))
                                            .foregroundColor(Theme.secondaryText)
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(Theme.secondaryText)
                                }
                                .padding()
                                .background(Theme.cardBackground)
                                .cornerRadius(16)
                            }
                        }
                        
                        // ⚠️ Опасная зона
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(icon: "exclamationmark.triangle.fill", title: "Danger Zone", color: .red)
                            
                            Button(action: {
                                showDeleteAlert = true
                                if hapticEnabled {
                                    let impact = UIImpactFeedbackGenerator(style: .heavy)
                                    impact.impactOccurred()
                                }
                            }) {
                                HStack {
                                    Image(systemName: "trash.fill")
                                        .foregroundColor(.red)
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("Delete All Content")
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(.red)
                                        Text("This action cannot be undone")
                                            .font(.system(size: 12))
                                            .foregroundColor(Theme.secondaryText)
                                    }
                                    Spacer()
                                    Image(systemName: "chevron.right")
                                        .foregroundColor(Theme.secondaryText)
                                }
                                .padding()
                                .background(Theme.cardBackground)
                                .cornerRadius(16)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 16)
                                        .stroke(Color.red.opacity(0.3), lineWidth: 2)
                                )
                            }
                        }
                        
                        // 📱 О приложении
                        VStack(alignment: .leading, spacing: 12) {
                            SectionHeader(icon: "info.circle.fill", title: "About", color: Theme.mintGreen)
                            
                            Button(action: {
                                showAboutSheet = true
                            }) {
                                VStack(alignment: .leading, spacing: 12) {
                                    HStack {
                                        Image(systemName: "fish.fill")
                                            .font(.system(size: 40))
                                            .foregroundColor(Theme.blueAccent)
                                        
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text("FishDay")
                                                .font(.system(size: 24, weight: .bold))
                                                .foregroundColor(Theme.whiteText)
                                            Text("Version 1.0")
                                                .font(.system(size: 14))
                                                .foregroundColor(Theme.secondaryText)
                                        }
                                        
                                        Spacer()
                                        
                                        Image(systemName: "chevron.right")
                                            .foregroundColor(Theme.secondaryText)
                                    }
                                    
                                    Divider()
                                        .background(Theme.secondaryText.opacity(0.3))
                                    
                                    Text("Your daily companion for mindfulness and productivity")
                                        .font(.system(size: 14))
                                        .foregroundColor(Theme.secondaryText)
                                        .lineSpacing(4)
                                }
                                .padding()
                                .background(Theme.cardBackground)
                                .cornerRadius(16)
                            }
                            
                            // 🌟 Фичи
                            VStack(spacing: 8) {
                                FeatureRow(icon: "checkmark.circle.fill", text: "Daily thoughts & reflections", color: Theme.mintGreen)
                                FeatureRow(icon: "checkmark.circle.fill", text: "Mood tracking", color: Theme.blueAccent)
                                FeatureRow(icon: "checkmark.circle.fill", text: "Streak management", color: .orange)
                                FeatureRow(icon: "checkmark.circle.fill", text: "Beautiful animations", color: .purple)
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(16)
                        }
                        
                        // 👨‍💻 Разработчик
                        VStack(spacing: 8) {
                            Text("Made with 💙 by FishDay Team")
                                .font(.system(size: 14))
                                .foregroundColor(Theme.secondaryText)
                            
                            Text("Keep swimming, keep growing 🐟")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(Theme.blueAccent)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.cardBackground.opacity(0.5))
                        .cornerRadius(16)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 100)
                }
            }
        }
        .alert("Delete All Content", isPresented: $showDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                viewModel.deleteAllContent(dayViewModel: dayVM)
                if hapticEnabled {
                    let impact = UINotificationFeedbackGenerator()
                    impact.notificationOccurred(.success)
                }
            }
        } message: {
            Text("This will delete all your created entries. This action cannot be undone.")
        }
        .alert("Reset Streak", isPresented: $showResetStreakAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Reset", role: .destructive) {
                dayVM.currentStreak = 0
                if hapticEnabled {
                    let impact = UINotificationFeedbackGenerator()
                    impact.notificationOccurred(.success)
                }
            }
        } message: {
            Text("Are you sure you want to reset your streak? This cannot be undone.")
        }
        .sheet(isPresented: $showAboutSheet) {
            AboutView()
        }
    }
    
    var weekEntries: Int {
        let calendar = Calendar.current
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: Date())!
        return dayVM.history.filter { $0.date >= weekAgo }.count
    }
    
    var monthEntries: Int {
        let calendar = Calendar.current
        let monthAgo = calendar.date(byAdding: .day, value: -30, to: Date())!
        return dayVM.history.filter { $0.date >= monthAgo }.count
    }
}

// 📊 Карточка статистики
struct StatsCard: View {
    let title: String
    let value: String
    let icon: String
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
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }
}

// 🎛 Переключатель настроек
struct SettingToggle: View {
    let icon: String
    let title: String
    let description: String
    @Binding var isOn: Bool
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 30)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(Theme.whiteText)
                
                Text(description)
                    .font(.system(size: 12))
                    .foregroundColor(Theme.secondaryText)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(color)
        }
        .padding()
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }
}

// 📑 Заголовок секции
struct SectionHeader: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon)
                .foregroundColor(color)
            Text(title)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(Theme.whiteText)
        }
    }
}

// ✅ Строка фичи
struct FeatureRow: View {
    let icon: String
    let text: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(color)
            Text(text)
                .font(.system(size: 14))
                .foregroundColor(Theme.whiteText)
            Spacer()
        }
    }
}

// 📱 О приложении детально
struct AboutView: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Заголовок
                VStack(spacing: 16) {
                    Text("🐟")
                        .font(.system(size: 80))
                    
                    Text("FishDay")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(Theme.whiteText)
                    
                    Text("Version 1.0")
                        .font(.system(size: 16))
                        .foregroundColor(Theme.secondaryText)
                }
                .padding(.top, 40)
                
                // Описание
                VStack(spacing: 12) {
                    Text("Your Daily Companion")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                    
                    Text("FishDay helps you stay mindful, track your mood, and build positive habits one day at a time.")
                        .font(.system(size: 14))
                        .foregroundColor(Theme.secondaryText)
                        .multilineTextAlignment(.center)
                        .lineSpacing(4)
                        .padding(.horizontal, 40)
                }
                
                Spacer()
                
                // Кнопка закрытия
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
    }
}
