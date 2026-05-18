//
//  AppTheme.swift — Colors, typography, spacing from UI reference
//

import SwiftUI

enum AppTheme {
    // MARK: - Brand palette
    static let primary = Color(hex: "6C5CE7")
    static let primaryDark = Color(hex: "5A4BD6")
    static let income = Color(hex: "2ECC71")
    static let incomeSoft = Color(hex: "E8F8EF")
    static let expense = Color(hex: "FF6B6B")
    static let expenseSoft = Color(hex: "FFEBEE")
    static let balanceGradientStart = Color(hex: "1ABC9C")
    static let balanceGradientEnd = Color(hex: "16A085")

    static let backgroundLight = Color(hex: "F5F6FA")
    static let backgroundDark = Color(hex: "12121A")
    static let cardLight = Color.white
    static let cardDark = Color(hex: "1E1E2A")
    static let textPrimary = Color.primary
    static let textSecondary = Color(hex: "8E8E93")
    static let fieldBackground = Color(hex: "F0F0F5")

    // MARK: - Layout
    static let cornerRadiusLarge: CGFloat = 20
    static let cornerRadiusMedium: CGFloat = 14
    static let cornerRadiusSmall: CGFloat = 10
    static let horizontalPadding: CGFloat = 20
    static let cardShadowRadius: CGFloat = 12
    static let cardShadowY: CGFloat = 4

    // MARK: - Typography
    static func titleFont(_ size: CGFloat = 22) -> Font {
        .system(size: size, weight: .bold, design: .rounded)
    }

    static func amountFont(_ size: CGFloat = 32) -> Font {
        .system(size: size, weight: .bold, design: .rounded)
    }

    static func bodyFont(_ size: CGFloat = 15) -> Font {
        .system(size: size, weight: .regular)
    }

    static func captionFont(_ size: CGFloat = 13) -> Font {
        .system(size: size, weight: .medium)
    }
}

// MARK: - Hex Color

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Adaptive surfaces

struct AppBackground: ViewModifier {
    @Environment(\.colorScheme) private var scheme

    func body(content: Content) -> some View {
        content
            .background(scheme == .dark ? AppTheme.backgroundDark : AppTheme.backgroundLight)
    }
}

struct AppCardStyle: ViewModifier {
    @Environment(\.colorScheme) private var scheme

    func body(content: Content) -> some View {
        content
            .background(scheme == .dark ? AppTheme.cardDark : AppTheme.cardLight)
            .clipShape(RoundedRectangle(cornerRadius: AppTheme.cornerRadiusLarge, style: .continuous))
            .shadow(
                color: Color.black.opacity(scheme == .dark ? 0.35 : 0.08),
                radius: AppTheme.cardShadowRadius,
                x: 0,
                y: AppTheme.cardShadowY
            )
    }
}

extension View {
    func appBackground() -> some View { modifier(AppBackground()) }
    func appCard() -> some View { modifier(AppCardStyle()) }
}
