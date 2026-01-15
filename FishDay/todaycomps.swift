
import SwiftUI

// MARK: - QuickActionCard
struct QuickActionCard: View {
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
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }
}

// MARK: - RecentEntryCard
struct RecentEntryCard: View {
    let entry: DayEntry
    let onToggleCompleted: () -> Void
    let onDelete: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                Text("🐟").font(.system(size: 28))
                VStack(alignment: .leading, spacing: 4) {
                    Text(entry.thought)
                        .font(.system(size: 15, weight: .medium))
                        .foregroundColor(Theme.whiteText)
                        .lineLimit(2)
                    HStack(spacing: 8) {
                        Text(entry.date, style: .date)
                            .font(.system(size: 12))
                            .foregroundColor(Theme.secondaryText)
                        if let moodValue = entry.mood, let mood = MoodLevel(rawValue: moodValue) {
                            Text(mood.emoji).font(.system(size: 14))
                        }
                    }
                }
                Spacer()
                Button(action: onDelete) {
                    Image(systemName: "trash")
                        .foregroundColor(.red.opacity(0.8))
                        .font(.system(size: 18))
                }
            }
            
            if !entry.focus.isEmpty {
                HStack {
                    Image(systemName: "target").font(.system(size: 12)).foregroundColor(Theme.blueAccent)
                    Text(entry.focus).font(.system(size: 13)).foregroundColor(Theme.secondaryText).lineLimit(1)
                    Spacer()
                    Button(action: onToggleCompleted) {
                        HStack(spacing: 4) {
                            Image(systemName: entry.isFocusCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(entry.isFocusCompleted ? Theme.mintGreen : Theme.secondaryText)
                                .font(.system(size: 16))
                            Text(entry.isFocusCompleted ? "Done" : "Todo")
                                .font(.system(size: 11, weight: .medium))
                                .foregroundColor(entry.isFocusCompleted ? Theme.mintGreen : Theme.secondaryText)
                        }
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(entry.isFocusCompleted ? Theme.mintGreen.opacity(0.2) : Theme.panelBlue)
                        .cornerRadius(10)
                    }
                }
            }
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 14).fill(Theme.cardBackground))
    }
}
