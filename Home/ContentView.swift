
import SwiftUI

struct ContentView: View {
    @StateObject private var appVM = AppViewModel()
    @StateObject private var dayVM = DayViewModel()
    @StateObject private var notificationVM = NotificationViewModel()
    @StateObject private var settingsVM = SettingsViewModel()
    
    var body: some View {
        Group {
            if appVM.showSplash {
                SplashView {
                    appVM.completeSplash()
                }
            } else if appVM.showOnboarding {
                OnboardingView {
                    appVM.completeOnboarding()
                }
            } else {
                MainTabView(dayVM: dayVM, notificationVM: notificationVM, settingsVM: settingsVM, selectedTab: $appVM.selectedTab)
                    .preferredColorScheme(.dark)
            }
        }
        .onAppear {
            dayVM.initializeDay()
        }
    }
}
