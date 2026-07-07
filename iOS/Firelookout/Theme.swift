import SwiftUI

/// Unique visual identity for Firelookout.
enum Theme {
    static let background = Color(hex: "#241010")
    static let accent = Color(hex: "#E85D3F")
    static let secondary = Color(hex: "#F2A65A")
    static let textPrimary = Color(hex: "#FBE9E1")

    static let titleFont: Font = .system(.largeTitle, design: .default).weight(.bold)
    static let bodyFont: Font = .system(.body, design: .default)

    static let cardCorner: CGFloat = 18
}

extension Color {
    init(hex: String) {
        let cleaned = hex.trimmingCharacters(in: CharacterSet(charactersIn: "#"))
        var rgb: UInt64 = 0
        Scanner(string: cleaned).scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255.0
        let g = Double((rgb >> 8) & 0xFF) / 255.0
        let b = Double(rgb & 0xFF) / 255.0
        self.init(red: r, green: g, blue: b)
    }
}
