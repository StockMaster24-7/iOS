import SwiftUI

public struct AppTextFieldConfiguration {

    // MARK: - Size

    public enum Size {
        case small
        case medium
        case large

        var textStyle: TextStyle {
            switch self {
            case .small: return AppText.bodySmall
            case .medium: return AppText.body
            case .large: return AppText.bodyLarge
            }
        }

        var height: CGFloat {
            switch self {
            case .small: return 40
            case .medium: return 48
            case .large: return 56
            }
        }

        var horizontalPadding: CGFloat {
            switch self {
            case .small: return AppTokens.Spacing.md
            case .medium: return AppTokens.Spacing.lg
            case .large: return AppTokens.Spacing.xl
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

        var iconSize: CGFloat {
            switch self {
            case .small: return 16
            case .medium: return 20
            case .large: return 24
            }
        }
    }

    // MARK: - State

    public enum State {
        case normal
        case focused
        case error
        case success
        case disabled

        var borderColor: Color {
            switch self {
            case .normal: return AppTokens.Colors.Semantic.borderInput
            case .focused: return AppTokens.Colors.Semantic.borderInputFocused
            case .error: return AppTokens.Colors.Semantic.borderCritical
            case .success: return AppTokens.Colors.Semantic.borderSuccess
            case .disabled: return AppTokens.Colors.Semantic.borderDisabled
            }
        }

        var backgroundColor: Color {
            switch self {
            case .disabled: return AppTokens.Colors.Semantic.bgDisabled
            default: return AppTokens.Colors.Semantic.bgSecondary
            }
        }

        var textColor: Color {
            switch self {
            case .disabled: return AppTokens.Colors.Semantic.textDisabled
            default: return AppTokens.Colors.Semantic.textPrimary
            }
        }
    }

    // MARK: - Keyboard Type

    public enum KeyboardType {
        case `default`
        case email
        case numeric
        case phone
        case url

        var uiKeyboardType: UIKeyboardType {
            switch self {
            case .default: return .default
            case .email: return .emailAddress
            case .numeric: return .numberPad
            case .phone: return .phonePad
            case .url: return .URL
            }
        }
    }
}
