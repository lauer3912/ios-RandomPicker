import SwiftUI

struct ThemeManager {
    // MARK: - Colors
    struct Colors {
        static let primary = Color(hex: "6366F1")
        static let secondary = Color(hex: "8B5CF6")
        static let accent = Color(hex: "F59E0B")
        static let backgroundLight = Color(hex: "F8FAFC")
        static let backgroundDark = Color(hex: "0F172A")
        static let textPrimary = Color(hex: "1E293B")
        static let textSecondary = Color(hex: "64748B")
        static let cardLight = Color.white
        static let cardDark = Color(hex: "1E293B")

        static let wheelColors: [Color] = [
            Color(hex: "6366F1"),
            Color(hex: "8B5CF6"),
            Color(hex: "EC4899"),
            Color(hex: "F59E0B"),
            Color(hex: "10B981"),
            Color(hex: "3B82F6"),
            Color(hex: "EF4444"),
            Color(hex: "14B8A6")
        ]
    }

    // MARK: - Color Scheme
    static func colorScheme(for theme: AppSettings.ThemeMode) -> ColorScheme? {
        switch theme {
        case .light: return .light
        case .dark: return .dark
        case .system: return nil
        }
    }
}

// MARK: - Color Extension
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255, (int >> 8) * 17, (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (1, 1, 1, 0)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

// MARK: - Adaptive Colors
struct AdaptiveColors {
    @Environment(\.colorScheme) var colorScheme

    var background: Color {
        colorScheme == .dark ? ThemeManager.Colors.backgroundDark : ThemeManager.Colors.backgroundLight
    }

    var card: Color {
        colorScheme == .dark ? ThemeManager.Colors.cardDark : ThemeManager.Colors.cardLight
    }

    var text: Color {
        colorScheme == .dark ? Color.white : ThemeManager.Colors.textPrimary
    }

    var textSecondary: Color {
        colorScheme == .dark ? Color.white.opacity(0.7) : ThemeManager.Colors.textSecondary
    }
}