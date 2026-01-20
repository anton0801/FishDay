
import SwiftUI

// MARK: - ThoughtMenuView
struct ThoughtMenuView: View {
    let onRandomThought: () -> Void
    let onWriteOwn: () -> Void
    let onCancel: () -> Void
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 24) {
                Text("Choose Thought")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                Text("How would you like to set your thought?")
                    .font(.system(size: 16))
                    .foregroundColor(Theme.secondaryText)
                    .multilineTextAlignment(.center)
                
                VStack(spacing: 16) {
                    Button(action: onRandomThought) {
                        HStack {
                            Image(systemName: "shuffle")
                                .font(.system(size: 24))
                                .foregroundColor(Theme.blueAccent)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Random Thought")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(Theme.whiteText)
                                Text("Get a random inspiring thought")
                                    .font(.system(size: 14))
                                    .foregroundColor(Theme.secondaryText)
                            }
                            Spacer()
                            Image(systemName: "arrow.right")
                                .foregroundColor(Theme.secondaryText)
                        }
                        .padding(20)
                        .background(Theme.cardBackground)
                        .cornerRadius(16)
                    }
                    
                    Button(action: onWriteOwn) {
                        HStack {
                            Image(systemName: "pencil")
                                .font(.system(size: 24))
                                .foregroundColor(Theme.mintGreen)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Write My Own")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(Theme.whiteText)
                                Text("Create your own thought")
                                    .font(.system(size: 14))
                                    .foregroundColor(Theme.secondaryText)
                            }
                            Spacer()
                            Image(systemName: "arrow.right")
                                .foregroundColor(Theme.secondaryText)
                        }
                        .padding(20)
                        .background(Theme.cardBackground)
                        .cornerRadius(16)
                    }
                    
                    Button(action: onCancel) {
                        HStack {
                            Image(systemName: "xmark")
                                .font(.system(size: 24))
                                .foregroundColor(Theme.lightBlue)
                            VStack(alignment: .leading, spacing: 4) {
                                Text("Keep Current")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(Theme.whiteText)
                                Text("Don't change the thought")
                                    .font(.system(size: 14))
                                    .foregroundColor(Theme.secondaryText)
                            }
                            Spacer()
                            Image(systemName: "arrow.right")
                                .foregroundColor(Theme.secondaryText)
                        }
                        .padding(20)
                        .background(Theme.cardBackground)
                        .cornerRadius(16)
                    }
                }
                .padding(.horizontal, 20)
                
                Spacer()
            }
        }
    }
}

// MARK: - CustomThoughtView
struct CustomThoughtView: View {
    @Binding var customThought: String
    let onSave: () -> Void
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.deepBlue.ignoresSafeArea()
                VStack(spacing: 20) {
                    Text("Write Your Thought")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(Theme.whiteText)
                        .padding(.top, 20)
                    
                    ZStack(alignment: .topLeading) {
                        if customThought.isEmpty {
                            Text("Write your thought here...")
                                .foregroundColor(Theme.secondaryText)
                                .padding(.top, 8)
                                .padding(.leading, 5)
                        }
                        TextEditor(text: $customThought)
                            .font(.system(size: 18))
                            .foregroundColor(Theme.whiteText)
                            .background(Color.black)
                    }
                    .padding()
                    .background(Theme.panelBlue)
                    .cornerRadius(16)
                    .frame(height: 200)
                    
                    Button(action: onSave) {
                        Text("Save Thought")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(Theme.whiteText)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Theme.mintGreen)
                            .cornerRadius(16)
                    }
                    .disabled(customThought.isEmpty)
                    .opacity(customThought.isEmpty ? 0.5 : 1.0)
                    
                    Spacer()
                }
                .padding()
            }
            .navigationBarItems(trailing: Button("Cancel") {
                presentationMode.wrappedValue.dismiss()
            }.foregroundColor(Theme.secondaryText))
        }
    }
}

// MARK: - MoodSelectionView
struct MoodSelectionView: View {
    @ObservedObject var viewModel: DayViewModel
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 30) {
                Text("How are you feeling?")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                VStack(spacing: 16) {
                    ForEach(MoodLevel.allCases, id: \.rawValue) { level in
                        Button(action: {
                            viewModel.currentMood = level.rawValue
                            presentationMode.wrappedValue.dismiss()
                        }) {
                            HStack {
                                Text(level.emoji).font(.system(size: 32))
                                Text(level.title).font(.system(size: 20, weight: .semibold)).foregroundColor(Theme.whiteText)
                                Spacer()
                                if viewModel.currentMood == level.rawValue {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.system(size: 24))
                                        .foregroundColor(Theme.mintGreen)
                                }
                            }
                            .padding(20)
                            .background(RoundedRectangle(cornerRadius: 16).fill(viewModel.currentMood == level.rawValue ? Theme.blueAccent.opacity(0.3) : Theme.cardBackground))
                            .overlay(RoundedRectangle(cornerRadius: 16).stroke(viewModel.currentMood == level.rawValue ? Theme.mintGreen : Color.clear, lineWidth: 2))
                        }
                    }
                }
                .padding(.horizontal, 20)
                Spacer()
            }
        }
    }
}

// MARK: - StreakDetailView
struct StreakDetailView: View {
    @ObservedObject var viewModel: DayViewModel
    @State private var animatedStreak = 0
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 40) {
                Text("Daily Streak").font(.system(size: 32, weight: .bold)).foregroundColor(Theme.whiteText).padding(.top, 40)
                
                ZStack {
                    Circle().stroke(Theme.panelBlue, lineWidth: 20).frame(width: 200, height: 200)
                    Circle()
                        .trim(from: 0, to: CGFloat(viewModel.currentStreak) / CGFloat(max(viewModel.bestStreak, 1)))
                        .stroke(LinearGradient(colors: [Theme.mintGreen, Theme.blueAccent], startPoint: .topLeading, endPoint: .bottomTrailing), style: StrokeStyle(lineWidth: 20, lineCap: .round))
                        .frame(width: 200, height: 200)
                        .rotationEffect(.degrees(-90))
                    VStack(spacing: 8) {
                        Text("\(animatedStreak)").font(.system(size: 56, weight: .bold)).foregroundColor(Theme.mintGreen)
                        Text("days").font(.system(size: 18)).foregroundColor(Theme.secondaryText)
                    }
                }
                
                VStack(spacing: 16) {
                    HStack {
                        Image(systemName: "flame.fill").foregroundColor(Theme.blueAccent)
                        Text("Current Streak").foregroundColor(Theme.secondaryText)
                        Spacer()
                        Text("\(viewModel.currentStreak)").font(.system(size: 24, weight: .bold)).foregroundColor(Theme.whiteText)
                    }
                    .padding()
                    .background(Theme.cardBackground)
                    .cornerRadius(16)
                    
                    HStack {
                        Image(systemName: "trophy.fill").foregroundColor(Theme.mintGreen)
                        Text("Best Streak").foregroundColor(Theme.secondaryText)
                        Spacer()
                        Text("\(viewModel.bestStreak)").font(.system(size: 24, weight: .bold)).foregroundColor(Theme.whiteText)
                    }
                    .padding()
                    .background(Theme.cardBackground)
                    .cornerRadius(16)
                }
                .padding(.horizontal, 20)
                Spacer()
            }
        }
        .onAppear {
            withAnimation(.spring(response: 1.0, dampingFraction: 0.7)) { animatedStreak = viewModel.currentStreak }
        }
    }
}

// MARK: - ReminderSettingsView
struct ReminderSettingsView: View {
    @ObservedObject var viewModel: NotificationViewModel
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 30) {
                Text("Reminders").font(.system(size: 32, weight: .bold)).foregroundColor(Theme.whiteText).padding(.top, 40)
                
                VStack(spacing: 20) {
                    Toggle(isOn: $viewModel.reminderEnabled) {
                        HStack {
                            Image(systemName: "bell.fill").foregroundColor(Theme.blueAccent)
                            Text("Daily Reminder").font(.system(size: 18, weight: .medium)).foregroundColor(Theme.whiteText)
                        }
                    }
                    .toggleStyle(SwitchToggleStyle(tint: Theme.mintGreen))
                    .padding()
                    .background(Theme.cardBackground)
                    .cornerRadius(16)
                    .onChange(of: viewModel.reminderEnabled) { _ in viewModel.toggleReminder() }
                    
                    if viewModel.reminderEnabled {
                        VStack(spacing: 12) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 50))
                                .foregroundColor(Theme.mintGreen)
                            Text("Reminder Enabled")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(Theme.whiteText)
                            Text("You'll receive daily reminders")
                                .font(.system(size: 14))
                                .foregroundColor(Theme.secondaryText)
                        }
                        .padding(30)
                        .background(Theme.cardBackground)
                        .cornerRadius(16)
                    }
                }
                .padding(.horizontal, 20)
                Spacer()
            }
        }
    }
}
