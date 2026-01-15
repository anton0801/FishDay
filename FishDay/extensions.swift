
import SwiftUI

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(.sRGB, red: Double(r) / 255, green: Double(g) / 255, blue: Double(b) / 255, opacity: Double(a) / 255)
    }
}

// MARK: - Theme
struct Theme {
    static let deepBlue = Color(hex: "071C29")
    static let panelBlue = Color(hex: "103447")
    static let mintGreen = Color(hex: "6FE3C1")
    static let blueAccent = Color(hex: "4FC3F7")
    static let lightBlue = Color(hex: "9FE6FF")
    static let whiteText = Color.white
    static let secondaryText = Color(hex: "9CB6C9")
    static let cardBackground = Color(hex: "1A4A5E")
    static let tabBarBackground = Color(hex: "0A2433")
}
