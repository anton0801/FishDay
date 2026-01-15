
import SwiftUI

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
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            ScrollView {
                VStack(spacing: 24) {
                    Text("Today").font(.system(size: 42, weight: .bold)).foregroundColor(Theme.whiteText).padding(.top, 20)
                    
                    ZStack {
                        RoundedRectangle(cornerRadius: 20)
                            .fill(LinearGradient(colors: [Theme.cardBackground, Theme.panelBlue], startPoint: .topLeading, endPoint: .bottomTrailing))
                            .shadow(color: Theme.mintGreen.opacity(0.2), radius: 10)
                        
                        VStack(spacing: 16) {
                            Text("🐟").font(.system(size: 50)).offset(x: swimOffset)
                            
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
                                }
                                
                                TextField("What's your focus today?", text: $viewModel.currentFocus)
                                    .font(.system(size: 16))
                                    .foregroundColor(Theme.whiteText)
                                    .padding(12)
                                    .background(Theme.panelBlue)
                                    .cornerRadius(10)
                            }
                            .padding(.horizontal, 20)
                        }
                        .padding(.vertical, 24)
                    }
                    .frame(height: 320)
                    .opacity(opacity)
                    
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
                        
                        Button(action: { viewModel.createNewEntry() }) {
                            Text("Create")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(Theme.whiteText)
                                .frame(width: 100)
                                .padding()
                                .background(Theme.mintGreen)
                                .cornerRadius(16)
                        }
                    }
                    
                    HStack(spacing: 16) {
                        Button(action: { showMoodSheet = true }) {
                            QuickActionCard(icon: "face.smiling", title: "Mood", value: viewModel.currentMood != nil ? MoodLevel(rawValue: viewModel.currentMood!)?.emoji ?? "?" : "?", color: Theme.blueAccent)
                        }
                        
                        Button(action: { showStreakSheet = true }) {
                            QuickActionCard(icon: "flame.fill", title: "Streak", value: "\(viewModel.currentStreak)", color: Theme.mintGreen)
                        }
                        
                        Button(action: { showReminderSheet = true }) {
                            QuickActionCard(icon: "bell.fill", title: "Reminder", value: notificationVM.reminderEnabled ? "ON" : "OFF", color: Theme.lightBlue)
                        }
                    }
                    
                    if !viewModel.history.isEmpty {
                        VStack(alignment: .leading, spacing: 16) {
                            Text("Recent Entries")
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(Theme.whiteText)
                            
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
        }
        .onAppear {
            withAnimation(.easeIn(duration: 0.5)) { opacity = 1.0 }
            withAnimation(.easeInOut(duration: 2.0).repeatForever(autoreverses: true)) { swimOffset = 10 }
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
    }
}
