import SwiftUI

public struct AppButtonConfiguration {

    // MARK: - Variant

    public enum Variant {
        case primary
        case secondary
        case success
        case critical
        case ghost

        fileprivate var backgroundColor: Color {
            switch self {
            case .primary: return AppTokens.Colors.Semantic.bgAccent
            case .secondary: return AppTokens.Colors.Semantic.bgSecondary
            case .success: return AppTokens.Colors.Semantic.bgSuccess
            case .critical: return AppTokens.Colors.Semantic.bgCritical
            case .ghost: return AppTokens.Colors.Core.transparent
            }
        }

        fileprivate var disabledBackgroundColor: Color {
            switch self {
            case .primary, .secondary, .success, .critical:
                return AppTokens.Colors.Semantic.bgDisabled
            case .ghost:
                return AppTokens.Colors.Core.transparent
            }
        }

        fileprivate var hoverBackgroundColor: Color {
            switch self {
            case .primary: AppTokens.Colors.Semantic.bgAccentActive
            case .secondary: AppTokens.Colors.Semantic.bgPrimaryActive
            case .success: Color(hex: "#007D4A")
            case .critical: Color(hex: "#D13B3B")
            case .ghost: AppTokens.Colors.Semantic.bgSecondary
            }
        }
    }

    // MARK: - Appearance

    public enum Appearance {
        case fill
        case outline
        case ghost

        func backgroundColor(for variant: Variant, isEnabled: Bool) -> Color {
            guard isEnabled else {
                return variant.disabledBackgroundColor
            }

            return switch self {
            case .fill:
                variant.backgroundColor
            case .outline, .ghost:
                AppTokens.Colors.Core.transparent
            }
        }

        func borderColor(for variant: Variant, isEnabled: Bool) -> Color {
            guard isEnabled else {
                return AppTokens.Colors.Semantic.borderDisabled
            }

            switch self {
            case .fill:
                return AppTokens.Colors.Core.transparent
            case .outline:
                return switch variant {
                case .primary: AppTokens.Colors.Semantic.borderAccent
                case .secondary: AppTokens.Colors.Semantic.borderPrimary
                case .success: AppTokens.Colors.Semantic.borderSuccess
                case .critical: AppTokens.Colors.Semantic.borderCritical
                case .ghost: AppTokens.Colors.Core.transparent
                }
            case .ghost:
                return AppTokens.Colors.Core.transparent
            }
        }

        func textColor(for variant: Variant, isEnabled: Bool) -> Color {
            guard isEnabled else {
                return AppTokens.Colors.Semantic.textDisabled
            }

            switch self {
            case .fill:
                return switch variant {
                case .primary, .success, .critical:
                    AppTokens.Colors.Semantic.textPrimaryOnColor
                case .secondary:
                    AppTokens.Colors.Semantic.textPrimary
                case .ghost:
                    AppTokens.Colors.Semantic.textPrimary
                }
            case .outline, .ghost:
                return switch variant {
                case .primary: AppTokens.Colors.Semantic.textAccent
                case .secondary: AppTokens.Colors.Semantic.textPrimary
                case .success: AppTokens.Colors.Semantic.textSuccess
                case .critical: AppTokens.Colors.Semantic.textCritical
                case .ghost: AppTokens.Colors.Semantic.textPrimary
                }
            }
        }

        func hoverColor(variant: Variant) -> Color {
            return variant.hoverBackgroundColor
        }
    }

    // MARK: - Size

    public enum Size {
        case small
        case medium
        case large

        var textStyle: TextStyle {
            switch self {
            case .small: return AppText.buttonSmall
            case .medium: return AppText.button
            case .large: return AppText.button
            }
        }

        var height: CGFloat {
            switch self {
            case .small: return 36
            case .medium: return 44
            case .large: return 52
            }
        }

        var horizontalPadding: CGFloat {
            switch self {
            case .small: return AppTokens.Spacing.md
            case .medium: return AppTokens.Spacing.xl
            case .large: return AppTokens.Spacing.xxl
            }
        }

        var verticalPadding: CGFloat {
            switch self {
            case .small: return AppTokens.Spacing.sm
            case .medium: return AppTokens.Spacing.md
            case .large: return AppTokens.Spacing.lg
            }
        }

        var cornerRadius: CGFloat {
            switch self {
            case .small: return AppTokens.BorderRadius.sm
            case .medium: return AppTokens.BorderRadius.md
            case .large: return AppTokens.BorderRadius.md
            }
        }
    }

    // MARK: - State

    public enum State {
        case normal
        case loading
        case disabled
    }
}
