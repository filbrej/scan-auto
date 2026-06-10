import SwiftUI

extension Color {
    static let background = Color(red: 0.03, green: 0.04, blue: 0.04)
    static let card = Color(red: 0.09, green: 0.11, blue: 0.11)
    static let panel = Color(red: 0.14, green: 0.16, blue: 0.15)
    static let lime = Color(red: 0.58, green: 0.78, blue: 0.18)
    static let ink = Color(red: 0.05, green: 0.07, blue: 0.06)
    static let secondaryText = Color.white.opacity(0.74)
    static let mutedText = Color.white.opacity(0.52)
    static let placeholderText = Color.white.opacity(0.68)
}
enum Spacing {
    static let xs: CGFloat = 8
    static let sm: CGFloat = 12
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
}

