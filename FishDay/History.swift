
import SwiftUI

// MARK: - HistoryView
struct HistoryView: View {
    @ObservedObject var viewModel: DayViewModel
    @State private var opacity: Double = 0.0
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 20) {
                Text("History").font(.system(size: 36, weight: .bold)).foregroundColor(Theme.whiteText).padding(.top, 40)
                
                if viewModel.history.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Text("🐟").font(.system(size: 60))
                        Text("No history yet").font(.system(size: 20, weight: .medium)).foregroundColor(Theme.secondaryText)
                        Text("Start creating entries!").font(.system(size: 16)).foregroundColor(Theme.secondaryText)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(viewModel.history.reversed()) { entry in
                            HistoryCard(entry: entry) {
                                viewModel.toggleFocusCompleted(for: entry.id)
                            }
                            .listRowBackground(Color.clear)
                            .listRowInsets(EdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20))
                            .listRowSeparator(.hidden)
                        }
                        .onDelete { indexSet in
                            let reversedIndices = IndexSet(indexSet.map { viewModel.history.count - 1 - $0 })
                            viewModel.deleteEntry(at: reversedIndices)
                        }
                    }
                    .listStyle(PlainListStyle())
                    .background(Theme.deepBlue)
                }
            }
            .opacity(opacity)
        }
        .onAppear {
            withAnimation(.easeIn(duration: 0.5)) { opacity = 1.0 }
        }
    }
}

// MARK: - HistoryCard
struct HistoryCard: View {
    let entry: DayEntry
    let onToggleCompleted: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                Text("🐟").font(.system(size: 32))
                VStack(alignment: .leading, spacing: 6) {
                    Text(entry.thought).font(.system(size: 16, weight: .medium)).foregroundColor(Theme.whiteText).lineLimit(2)
                    Text(entry.date, style: .date).font(.system(size: 14)).foregroundColor(Theme.secondaryText)
                    if let moodValue = entry.mood, let mood = MoodLevel(rawValue: moodValue) {
                        HStack {
                            Text(mood.emoji).font(.system(size: 16))
                            Text(mood.title).font(.system(size: 12)).foregroundColor(Theme.secondaryText)
                        }
                    }
                }
                Spacer()
            }
            
            if !entry.focus.isEmpty {
                HStack {
                    Image(systemName: "target").font(.system(size: 14)).foregroundColor(Theme.blueAccent)
                    Text(entry.focus).font(.system(size: 14)).foregroundColor(Theme.secondaryText).lineLimit(1)
                    Spacer()
                    Button(action: onToggleCompleted) {
                        HStack(spacing: 6) {
                            Image(systemName: entry.isFocusCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(entry.isFocusCompleted ? Theme.mintGreen : Theme.secondaryText)
                            Text(entry.isFocusCompleted ? "Done" : "Complete")
                                .font(.system(size: 12, weight: .medium))
                                .foregroundColor(entry.isFocusCompleted ? Theme.mintGreen : Theme.secondaryText)
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(entry.isFocusCompleted ? Theme.mintGreen.opacity(0.2) : Theme.panelBlue)
                        .cornerRadius(12)
                    }
                }
                .padding(.top, 4)
            }
        }
        .padding()
        .background(RoundedRectangle(cornerRadius: 16).fill(Theme.cardBackground))
    }
}
