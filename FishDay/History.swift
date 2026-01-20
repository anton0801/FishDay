
import SwiftUI

// MARK: - HistoryView
struct HistoryView: View {
    @ObservedObject var viewModel: DayViewModel
    @State private var opacity: Double = 0.0
    @State private var searchText = ""
    @State private var showOnlyFavorites = false
    
    var filteredHistory: [DayEntry] {
        var entries = viewModel.history
        
        // Фильтр по избранному
        if showOnlyFavorites {
            entries = entries.filter { $0.favorited }
        }
        
        // Поиск
        if !searchText.isEmpty {
            entries = entries.filter { entry in
                entry.thought.localizedCaseInsensitiveContains(searchText) ||
                entry.focus.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return entries.sorted { $0.date > $1.date }
    }
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Заголовок
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("History")
                            .font(.system(size: 36, weight: .bold))
                            .foregroundColor(Theme.whiteText)
                        
                        if !viewModel.history.isEmpty {
                            Text("\(filteredHistory.count) of \(viewModel.history.count) entries")
                                .font(.system(size: 14))
                                .foregroundColor(Theme.secondaryText)
                        }
                    }
                    
                    Spacer()
                    
                    // Кнопка избранного
                    Button(action: {
                        withAnimation {
                            showOnlyFavorites.toggle()
                        }
                    }) {
                        Image(systemName: showOnlyFavorites ? "star.fill" : "star")
                            .font(.system(size: 24))
                            .foregroundColor(showOnlyFavorites ? .yellow : Theme.secondaryText)
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 40)
                .padding(.bottom, 16)
                
                // Поиск
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundColor(Theme.secondaryText)
                    
                    TextField("Search entries...", text: $searchText)
                        .foregroundColor(Theme.whiteText)
                }
                .padding(12)
                .background(Theme.cardBackground)
                .cornerRadius(12)
                .padding(.horizontal, 20)
                .padding(.bottom, 16)
                
                if viewModel.history.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Text("🐟").font(.system(size: 60))
                        Text("No history yet").font(.system(size: 20, weight: .medium)).foregroundColor(Theme.secondaryText)
                        Text("Start creating entries!").font(.system(size: 16)).foregroundColor(Theme.secondaryText)
                    }
                    Spacer()
                } else if filteredHistory.isEmpty {
                    Spacer()
                    VStack(spacing: 16) {
                        Text("🔍").font(.system(size: 60))
                        Text("No results found").font(.system(size: 20, weight: .medium)).foregroundColor(Theme.secondaryText)
                        Text("Try adjusting your search").font(.system(size: 16)).foregroundColor(Theme.secondaryText)
                    }
                    Spacer()
                } else {
                    List {
                        ForEach(filteredHistory) { entry in
                            HistoryCard(entry: entry, viewModel: viewModel)
                                .listRowBackground(Color.clear)
                                .listRowInsets(EdgeInsets(top: 8, leading: 20, bottom: 8, trailing: 20))
                                .listRowSeparator(.hidden)
                        }
                        .onDelete { indexSet in
                            deleteEntries(at: indexSet)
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
    
    func deleteEntries(at offsets: IndexSet) {
        for index in offsets {
            let entryToDelete = filteredHistory[index]
            if let originalIndex = viewModel.history.firstIndex(where: { $0.id == entryToDelete.id }) {
                viewModel.deleteEntry(at: IndexSet(integer: originalIndex))
            }
        }
    }
}

// MARK: - HistoryCard
struct HistoryCard: View {
    let entry: DayEntry
    @ObservedObject var viewModel: DayViewModel
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                Text("🐟").font(.system(size: 32))
                
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(entry.thought)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(Theme.whiteText)
                            .lineLimit(2)
                        
                        Spacer()
                        
                        // Избранное
                        Button(action: {
                            toggleFavorite()
                        }) {
                            Image(systemName: entry.favorited ? "star.fill" : "star")
                                .foregroundColor(entry.favorited ? .yellow : Theme.secondaryText)
                        }
                    }
                    
                    Text(entry.date, style: .date)
                        .font(.system(size: 14))
                        .foregroundColor(Theme.secondaryText)
                    
                    if let moodValue = entry.mood, let mood = MoodLevel(rawValue: moodValue) {
                        HStack(spacing: 4) {
                            Text(mood.emoji).font(.system(size: 16))
                            Text(mood.title).font(.system(size: 12)).foregroundColor(Theme.secondaryText)
                        }
                    }
                }
            }
            
            // Фокус
            if !entry.focus.isEmpty {
                HStack {
                    Image(systemName: "target")
                        .font(.system(size: 14))
                        .foregroundColor(Theme.blueAccent)
                    
                    Text(entry.focus)
                        .font(.system(size: 14))
                        .foregroundColor(Theme.secondaryText)
                        .lineLimit(1)
                    
                    Spacer()
                    
                    Button(action: {
                        viewModel.toggleFocusCompleted(for: entry.id)
                    }) {
                        HStack(spacing: 6) {
                            Image(systemName: entry.isFocusCompleted ? "checkmark.circle.fill" : "circle")
                                .foregroundColor(entry.isFocusCompleted ? Theme.mintGreen : Theme.secondaryText)
                            Text(entry.isFocusCompleted ? "Done" : "To Do")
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
    
    // Локальная функция для переключения избранного
    private func toggleFavorite() {
        if let index = viewModel.history.firstIndex(where: { $0.id == entry.id }) {
            viewModel.history[index].favorited.toggle()
            viewModel.saveHistory()
        }
    }
}

// MARK: - MetricBadge
struct MetricBadge: View {
    let icon: String
    let value: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .font(.system(size: 12))
            Text(value)
                .font(.system(size: 12, weight: .semibold))
        }
        .foregroundColor(color)
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(color.opacity(0.2))
        .cornerRadius(6)
    }
}

// MARK: - FilterSheet
struct FilterSheet: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedFilter: HistoryFilter
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text("Filter Entries")
                    .font(.system(size: 24, weight: .bold))
                    .foregroundColor(Theme.whiteText)
                    .padding(.top, 40)
                
                VStack(spacing: 12) {
                    ForEach(HistoryFilter.allCases, id: \.self) { filter in
                        Button(action: {
                            selectedFilter = filter
                            dismiss()
                        }) {
                            HStack {
                                Image(systemName: filter.icon)
                                    .foregroundColor(filter.color)
                                Text(filter.title)
                                    .font(.system(size: 16, weight: .medium))
                                    .foregroundColor(Theme.whiteText)
                                Spacer()
                                if selectedFilter == filter {
                                    Image(systemName: "checkmark")
                                        .foregroundColor(Theme.mintGreen)
                                }
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(12)
                        }
                    }
                }
                .padding(.horizontal, 20)
                
                Spacer()
                
                Button(action: { dismiss() }) {
                    Text("Close")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Theme.panelBlue)
                        .cornerRadius(16)
                        .padding(.horizontal, 20)
                }
                .padding(.bottom, 40)
            }
        }
    }
}

// MARK: - Enums
enum HistoryFilter: CaseIterable {
    case all, great, needsAttention, completed, incomplete
    
    var title: String {
        switch self {
        case .all: return "All Entries"
        case .great: return "Great Mood"
        case .needsAttention: return "Needs Attention"
        case .completed: return "Completed"
        case .incomplete: return "Incomplete"
        }
    }
    
    var icon: String {
        switch self {
        case .all: return "list.bullet"
        case .great: return "star.fill"
        case .needsAttention: return "exclamationmark.triangle"
        case .completed: return "checkmark.circle.fill"
        case .incomplete: return "circle"
        }
    }
    
    var color: Color {
        switch self {
        case .all: return Theme.blueAccent
        case .great: return .green
        case .needsAttention: return .red
        case .completed: return Theme.mintGreen
        case .incomplete: return .orange
        }
    }
}

enum SortOption {
    case dateNewest, dateOldest, moodBest, moodWorst
}
