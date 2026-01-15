
import SwiftUI

struct SettingsView: View {
    @ObservedObject var viewModel: SettingsViewModel
    @ObservedObject var dayVM: DayViewModel
    @State private var showDeleteAlert = false
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 20) {
                Text("Settings").font(.system(size: 36, weight: .bold)).foregroundColor(Theme.whiteText).padding(.top, 40)
                
                ScrollView {
                    VStack(spacing: 16) {
                        Button(action: { showDeleteAlert = true }) {
                            HStack {
                                Image(systemName: "trash.fill").foregroundColor(.red)
                                Text("Delete All Content").font(.system(size: 18, weight: .medium)).foregroundColor(.red)
                                Spacer()
                            }
                            .padding()
                            .background(Theme.cardBackground)
                            .cornerRadius(16)
                        }
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("About").font(.system(size: 18, weight: .bold)).foregroundColor(Theme.whiteText)
                            Text("FishDay v1.0").font(.system(size: 14)).foregroundColor(Theme.secondaryText)
                            Text("Your daily companion for mindfulness").font(.system(size: 14)).foregroundColor(Theme.secondaryText)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding()
                        .background(Theme.cardBackground)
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
            }
        } message: {
            Text("This will delete all your created entries. This action cannot be undone.")
        }
    }
}
