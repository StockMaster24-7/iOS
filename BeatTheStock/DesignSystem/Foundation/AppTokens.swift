import SwiftUI

// MARK: - App Design Tokens (BeatTheStock Design System)

public struct AppTokens {

    // MARK: - Colors

    public struct Colors {

        // MARK: Core Colors (Raw Hex Values)

        public struct Core {
            public static let transparent = Color.clear

            // BeatTheStock Brand Colors
            public static let redOrange = Color(hex: "#FF3D03")
            public static let white = Color(hex: "#FFFFFF")
            public static let black = Color(hex: "#1D1D1E")
            public static let darkGreen = Color(hex: "#01603B")
            public static let darkCharcoal = Color(hex: "#223430")
            public static let lightGray = Color(hex: "#AEB6B4")

            // Additional App Colors
            public static let lightBlue = Color(hex: "#F5F9FF")
            public static let red = Color(hex: "#F04343")
            public static let blue = Color(hex: "#1E6FF5")
            public static let gray = Color(hex: "#7B8BA3")
            public static let green = Color(hex: "#158F40")

            // Extended Neutral Palette
            public struct Neutral {
                public static let neutral0 = Color(hex: "#FFFFFF")
                public static let neutral100 = Color(hex: "#F7F7F8")
                public static let neutral200 = Color(hex: "#E2E2E4")
                public static let neutral300 = Color(hex: "#C8C9CB")
                public static let neutral400 = Color(hex: "#B2B2B3")
                public static let neutral500 = Color(hex: "#909192")
                public static let neutral600 = Color(hex: "#696A6D")
                public static let neutral700 = Color(hex: "#4F5054")
                public static let neutral800 = Color(hex: "#3E3F42")
                public static let neutral900 = Color(hex: "#2A2A2D")
                public static let neutral1000 = Color(hex: "#141415")
            }
        }

        // MARK: Semantic Colors (Light & Dark Mode Support)

        public struct Semantic {
            // MARK: Background Colors
            public static let bgPrimary = Color(light: Core.white, dark: Core.black)
            public static let bgSecondary = Color(light: Core.Neutral.neutral100, dark: Core.Neutral.neutral900)
            public static let bgTertiary = Color(light: Core.Neutral.neutral200, dark: Core.Neutral.neutral800)
            public static let bgAccent = Core.redOrange
            public static let bgAccentSubtle = Color(light: Core.lightBlue, dark: Core.Neutral.neutral800)
            public static let bgSuccess = Core.darkGreen
            public static let bgSuccessSubtle = Color(light: Color(hex: "#ECF9EE"), dark: Color(hex: "#043420"))
            public static let bgCritical = Core.red
            public static let bgCriticalSubtle = Color(light: Color(hex: "#FCEFEE"), dark: Color(hex: "#5A0E07"))
            public static let bgWarning = Color(light: Color(hex: "#FFF6DB"), dark: Color(hex: "#654A0B"))
            public static let bgInfo = Core.blue
            public static let bgInfoSubtle = Core.lightBlue
            public static let bgDisabled = Color(light: Core.Neutral.neutral300, dark: Core.Neutral.neutral700)
            public static let bgPrimaryActive = Color(light: Core.Neutral.neutral200, dark: Core.Neutral.neutral900)
            public static let bgAccentActive = Color(hex: "#E63600")
            public static let bgInverse = Color(light: Core.black, dark: Core.white)

            // MARK: Border Colors
            public static let borderPrimary = Color(light: Core.Neutral.neutral300, dark: Core.Neutral.neutral700)
            public static let borderSecondary = Color(light: Core.Neutral.neutral200, dark: Core.Neutral.neutral800)
            public static let borderInput = Color(light: Core.Neutral.neutral400, dark: Core.Neutral.neutral600)
            public static let borderInputFocused = Core.blue
            public static let borderAccent = Core.redOrange
            public static let borderSuccess = Core.darkGreen
            public static let borderWarning = Color(hex: "#FAC900")
            public static let borderCritical = Core.red
            public static let borderDisabled = Color(light: Core.Neutral.neutral300, dark: Core.Neutral.neutral800)

            // MARK: Text Colors
            public static let textPrimary = Color(light: Core.darkCharcoal, dark: Core.white)
            public static let textSecondary = Color(light: Core.gray, dark: Core.lightGray)
            public static let textAccent = Core.redOrange
            public static let textPrimaryOnColor = Core.white
            public static let textSecondaryOnColor = Core.Neutral.neutral100
            public static let textDisabled = Color(light: Core.Neutral.neutral400, dark: Core.Neutral.neutral600)
            public static let textSuccess = Core.darkGreen
            public static let textWarning = Color(hex: "#8E6C10")
            public static let textCritical = Core.red
            public static let textInfo = Core.blue
            public static let textPlaceholder = Color(light: Core.Neutral.neutral500, dark: Core.Neutral.neutral500)
        }
    }

    // MARK: - Typography

    public struct Typography {

        public struct FontFamily {
            public static let heading = "Inter"
            public static let body = "Inter"
        }

        public struct FontSize {
            public static let xs: CGFloat = 12
            public static let sm: CGFloat = 14
            public static let md: CGFloat = 16
            public static let lg: CGFloat = 18
            public static let xl: CGFloat = 20
            public static let xxl: CGFloat = 24
            public static let xxxl: CGFloat = 28
            public static let display: CGFloat = 34
        }

        public struct FontWeight {
            public static let regular: Font.Weight = .regular
            public static let medium: Font.Weight = .medium
            public static let semibold: Font.Weight = .semibold
            public static let bold: Font.Weight = .bold
        }

        public struct LineHeight {
            public static let tight: CGFloat = 1.2
            public static let normal: CGFloat = 1.5
            public static let relaxed: CGFloat = 1.75
        }
    }

    // MARK: - Spacing

    public struct Spacing {
        public static let xxs: CGFloat = 2
        public static let xs: CGFloat = 4
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 12
        public static let lg: CGFloat = 16
        public static let xl: CGFloat = 20
        public static let xxl: CGFloat = 24
        public static let xxxl: CGFloat = 32
        public static let huge: CGFloat = 48
    }

    // MARK: - Border Radius

    public struct BorderRadius {
        public static let none: CGFloat = 0
        public static let xs: CGFloat = 4
        public static let sm: CGFloat = 8
        public static let md: CGFloat = 12
        public static let lg: CGFloat = 16
        public static let xl: CGFloat = 20
        public static let xxl: CGFloat = 24
        public static let full: CGFloat = 9999
    }

    // MARK: - Border Width

    public struct BorderWidth {
        public static let none: CGFloat = 0
        public static let thin: CGFloat = 0.5
        public static let normal: CGFloat = 1
        public static let medium: CGFloat = 1.5
        public static let thick: CGFloat = 2
    }

    // MARK: - Shadows

    public struct Shadow {
        public static let none = (color: Color.clear, radius: CGFloat(0), x: CGFloat(0), y: CGFloat(0))
        public static let sm = (color: Color.black.opacity(0.1), radius: CGFloat(2), x: CGFloat(0), y: CGFloat(1))
        public static let md = (color: Color.black.opacity(0.15), radius: CGFloat(4), x: CGFloat(0), y: CGFloat(2))
        public static let lg = (color: Color.black.opacity(0.2), radius: CGFloat(8), x: CGFloat(0), y: CGFloat(4))
        public static let xl = (color: Color.black.opacity(0.25), radius: CGFloat(16), x: CGFloat(0), y: CGFloat(8))
    }

    // MARK: - Animation

    public struct Animation {
        public static let fast: SwiftUI.Animation = .easeInOut(duration: 0.15)
        public static let normal: SwiftUI.Animation = .easeInOut(duration: 0.25)
        public static let slow: SwiftUI.Animation = .easeInOut(duration: 0.35)
        public static let spring: SwiftUI.Animation = .spring(response: 0.35, dampingFraction: 0.7)
    }

    // MARK: - Opacity

    public struct Opacity {
        public static let transparent: Double = 0.0
        public static let low: Double = 0.25
        public static let medium: Double = 0.5
        public static let high: Double = 0.75
        public static let opaque: Double = 1.0
    }
}

// MARK: - Hex to Color Extension

extension Color {
    public init(hex: String, opacity: Double = 1.0) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")

        var rgb: UInt64 = 0
        Scanner(string: hexSanitized).scanHexInt64(&rgb)

        let red = Double((rgb & 0xFF0000) >> 16) / 255.0
        let green = Double((rgb & 0x00FF00) >> 8) / 255.0
        let blue = Double(rgb & 0x0000FF) / 255.0

        self.init(red: red, green: green, blue: blue, opacity: opacity)
    }
}

// MARK: - Light/Dark Mode Support

extension Color {
    public init(light: Color, dark: Color) {
        #if os(macOS)
        self.init(NSColor(name: nil) { appearance in
            appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua ? NSColor(dark) : NSColor(light)
        })
        #else
        self.init(UIColor { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light)
        })
        #endif
    }
}

// MARK: - TextStyle

public struct TextStyle {
    public let font: Font
    public let lineHeight: CGFloat?
    public let fontSize: CGFloat

    public init(font: Font, lineHeight: CGFloat? = nil, fontSize: CGFloat) {
        self.font = font
        self.lineHeight = lineHeight
        self.fontSize = fontSize
    }

    public init(weight: Font.Weight, size: CGFloat, lineHeight: CGFloat? = nil) {
        self.font = Font.system(size: size, weight: weight)
        self.lineHeight = lineHeight
        self.fontSize = size
    }
}

// MARK: - Text Extension for TextStyle

extension View {
    public func textStyle(_ style: TextStyle) -> some View {
        var result: AnyView = AnyView(self.font(style.font))

        if let lineHeight = style.lineHeight {
            let lineSpacing = lineHeight - style.fontSize
            result = AnyView(result.lineSpacing(lineSpacing))
        }

        return result
    }
}

// MARK: - App Text Styles

public struct AppText {
    public static let display = TextStyle(
        weight: AppTokens.Typography.FontWeight.bold,
        size: AppTokens.Typography.FontSize.display,
        lineHeight: 42
    )

    public static let h1 = TextStyle(
        weight: AppTokens.Typography.FontWeight.bold,
        size: AppTokens.Typography.FontSize.xxxl,
        lineHeight: 36
    )

    public static let h2 = TextStyle(
        weight: AppTokens.Typography.FontWeight.bold,
        size: AppTokens.Typography.FontSize.xxl,
        lineHeight: 32
    )

    public static let h3 = TextStyle(
        weight: AppTokens.Typography.FontWeight.semibold,
        size: AppTokens.Typography.FontSize.xl,
        lineHeight: 28
    )

    public static let bodyLarge = TextStyle(
        weight: AppTokens.Typography.FontWeight.regular,
        size: AppTokens.Typography.FontSize.lg,
        lineHeight: 28
    )

    public static let body = TextStyle(
        weight: AppTokens.Typography.FontWeight.regular,
        size: AppTokens.Typography.FontSize.md,
        lineHeight: 24
    )

    public static let bodyMedium = TextStyle(
        weight: AppTokens.Typography.FontWeight.medium,
        size: AppTokens.Typography.FontSize.md,
        lineHeight: 24
    )

    public static let bodySemibold = TextStyle(
        weight: AppTokens.Typography.FontWeight.semibold,
        size: AppTokens.Typography.FontSize.md,
        lineHeight: 24
    )

    public static let bodySmall = TextStyle(
        weight: AppTokens.Typography.FontWeight.regular,
        size: AppTokens.Typography.FontSize.sm,
        lineHeight: 20
    )

    public static let bodySmallMedium = TextStyle(
        weight: AppTokens.Typography.FontWeight.medium,
        size: AppTokens.Typography.FontSize.sm,
        lineHeight: 20
    )

    public static let caption = TextStyle(
        weight: AppTokens.Typography.FontWeight.regular,
        size: AppTokens.Typography.FontSize.xs,
        lineHeight: 16
    )

    public static let captionMedium = TextStyle(
        weight: AppTokens.Typography.FontWeight.medium,
        size: AppTokens.Typography.FontSize.xs,
        lineHeight: 16
    )

    public static let button = TextStyle(
        weight: AppTokens.Typography.FontWeight.semibold,
        size: AppTokens.Typography.FontSize.md,
        lineHeight: 24
    )

    public static let buttonSmall = TextStyle(
        weight: AppTokens.Typography.FontWeight.semibold,
        size: AppTokens.Typography.FontSize.sm,
        lineHeight: 20
    )
}
