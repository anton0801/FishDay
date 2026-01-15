
import SwiftUI

struct MainTabView: View {
    @ObservedObject var dayVM: DayViewModel
    @ObservedObject var notificationVM: NotificationViewModel
    @ObservedObject var settingsVM: SettingsViewModel
    @Binding var selectedTab: Int
    
    var body: some View {
        TabView(selection: $selectedTab) {
            MainDayView(viewModel: dayVM, notificationVM: notificationVM)
                .tabItem {
                    Label("Today", systemImage: "sun.max.fill")
                }
                .tag(0)
            
            HistoryView(viewModel: dayVM)
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }
                .tag(1)
            
            SettingsView(viewModel: settingsVM, dayVM: dayVM)
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
                .tag(2)
        }
        .accentColor(Theme.mintGreen)
    }
}
