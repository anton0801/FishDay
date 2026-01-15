
import SwiftUI

// MARK: - SplashView
struct SplashView: View {
    let onComplete: () -> Void
    @State private var opacity: Double = 0.0
    @State private var scale: CGFloat = 0.5
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack(spacing: 20) {
                Text("🐟").font(.system(size: 80)).scaleEffect(scale)
                Text("FishDay").font(.system(size: 48, weight: .bold)).foregroundColor(Theme.whiteText)
                Text("Your daily companion").font(.system(size: 18)).foregroundColor(Theme.secondaryText)
            }
            .opacity(opacity)
        }
        .onAppear {
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6)) {
                opacity = 1.0
                scale = 1.0
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.5) { onComplete() }
        }
    }
}

// MARK: - OnboardingView
struct OnboardingView: View {
    let onComplete: () -> Void
    @State private var currentPage = 0
    
    var body: some View {
        ZStack {
            Theme.deepBlue.ignoresSafeArea()
            VStack {
                TabView(selection: $currentPage) {
                    OnboardingPage(icon: "sun.max.fill", title: "Daily Thought", description: "Start your day with a positive thought", color: Theme.mintGreen).tag(0)
                    OnboardingPage(icon: "target", title: "Simple Focus", description: "Keep one simple focus for today", color: Theme.blueAccent).tag(1)
                    OnboardingPage(icon: "flame.fill", title: "Build Streaks", description: "Track your daily progress", color: Theme.lightBlue).tag(2)
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .always))
                
                Button(action: onComplete) {
                    Text("Get Started")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(Theme.whiteText)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(LinearGradient(colors: [Theme.blueAccent, Theme.mintGreen], startPoint: .leading, endPoint: .trailing))
                        .cornerRadius(16)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 40)
            }
        }
    }
}

// MARK: - OnboardingPage
struct OnboardingPage: View {
    let icon: String
    let title: String
    let description: String
    let color: Color
    @State private var animate = false
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: icon).font(.system(size: 80)).foregroundColor(color).scaleEffect(animate ? 1.1 : 1.0)
            Text(title).font(.system(size: 32, weight: .bold)).foregroundColor(Theme.whiteText)
            Text(description).font(.system(size: 18)).foregroundColor(Theme.secondaryText).multilineTextAlignment(.center).padding(.horizontal, 40)
        }
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) { animate = true }
        }
    }
}
