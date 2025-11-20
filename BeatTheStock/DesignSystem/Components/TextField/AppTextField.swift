import SwiftUI

public struct AppTextField: View {
    // MARK: - Properties

    private let title: String
    private let placeholder: String
    @Binding private var text: String
    private let size: AppTextFieldConfiguration.Size
    private let keyboardType: AppTextFieldConfiguration.KeyboardType
    private let isSecure: Bool
    private let leadingIcon: String?
    private let trailingIcon: String?
    private let trailingAction: (() -> Void)?
    private let errorMessage: String?
    private let successMessage: String?
    private let isDisabled: Bool
    private let autocapitalization: TextInputAutocapitalization

    @FocusState private var isFocused: Bool
    @State private var isSecureTextVisible: Bool = false

    // MARK: - Computed Properties

    private var state: AppTextFieldConfiguration.State {
        if isDisabled {
            return .disabled
        } else if let _ = errorMessage {
            return .error
        } else if let _ = successMessage {
            return .success
        } else if isFocused {
            return .focused
        } else {
            return .normal
        }
    }

    // MARK: - Initialization

    public init(
        title: String = "",
        placeholder: String,
        text: Binding<String>,
        size: AppTextFieldConfiguration.Size = .medium,
        keyboardType: AppTextFieldConfiguration.KeyboardType = .default,
        isSecure: Bool = false,
        leadingIcon: String? = nil,
        trailingIcon: String? = nil,
        trailingAction: (() -> Void)? = nil,
        errorMessage: String? = nil,
        successMessage: String? = nil,
        isDisabled: Bool = false,
        autocapitalization: TextInputAutocapitalization = .sentences
    ) {
        self.title = title
        self.placeholder = placeholder
        self._text = text
        self.size = size
        self.keyboardType = keyboardType
        self.isSecure = isSecure
        self.leadingIcon = leadingIcon
        self.trailingIcon = trailingIcon
        self.trailingAction = trailingAction
        self.errorMessage = errorMessage
        self.successMessage = successMessage
        self.isDisabled = isDisabled
        self.autocapitalization = autocapitalization
    }

    // MARK: - Body

    public var body: some View {
        VStack(alignment: .leading, spacing: AppTokens.Spacing.sm) {
            // Title Label
            if !title.isEmpty {
                Text(title)
                    .textStyle(AppText.bodySmallMedium)
                    .foregroundColor(AppTokens.Colors.Semantic.textSecondary)
            }

            // Text Field Container
            HStack(spacing: AppTokens.Spacing.md) {
                // Leading Icon
                if let leadingIcon = leadingIcon {
                    Image(systemName: leadingIcon)
                        .font(.system(size: size.iconSize))
                        .foregroundColor(iconColor)
                }

                // Text Field
                textFieldContent
                    .textStyle(size.textStyle)
                    .foregroundColor(state.textColor)
                    .textInputAutocapitalization(autocapitalization)
                    .keyboardType(keyboardType.uiKeyboardType)
                    .disabled(isDisabled)
                    .focused($isFocused)

                // Trailing Icon/Action
                trailingContent
            }
            .padding(.horizontal, size.horizontalPadding)
            .padding(.vertical, size.verticalPadding)
            .frame(height: size.height)
            .background(
                RoundedRectangle(cornerRadius: size.cornerRadius)
                    .fill(state.backgroundColor)
            )
            .overlay(
                RoundedRectangle(cornerRadius: size.cornerRadius)
                    .strokeBorder(state.borderColor, lineWidth: AppTokens.BorderWidth.medium)
            )
            .animation(AppTokens.Animation.fast, value: state)

            // Helper Text (Error or Success Message)
            if let errorMessage = errorMessage {
                helperText(errorMessage, isError: true)
            } else if let successMessage = successMessage {
                helperText(successMessage, isError: false)
            }
        }
    }

    // MARK: - View Builders

    @ViewBuilder
    private var textFieldContent: some View {
        if isSecure && !isSecureTextVisible {
            SecureField(placeholder, text: $text)
                .textContentType(.password)
        } else {
            TextField(placeholder, text: $text)
                .textContentType(isSecure ? .password : nil)
        }
    }

    @ViewBuilder
    private var trailingContent: some View {
        if isSecure {
            Button(action: {
                isSecureTextVisible.toggle()
            }) {
                Image(systemName: isSecureTextVisible ? "eye.slash" : "eye")
                    .font(.system(size: size.iconSize))
                    .foregroundColor(iconColor)
            }
        } else if let trailingIcon = trailingIcon {
            if let action = trailingAction {
                Button(action: action) {
                    Image(systemName: trailingIcon)
                        .font(.system(size: size.iconSize))
                        .foregroundColor(iconColor)
                }
            } else {
                Image(systemName: trailingIcon)
                    .font(.system(size: size.iconSize))
                    .foregroundColor(iconColor)
            }
        }
    }

    private func helperText(_ message: String, isError: Bool) -> some View {
        HStack(spacing: AppTokens.Spacing.xs) {
            Image(systemName: isError ? "exclamationmark.circle.fill" : "checkmark.circle.fill")
                .font(.system(size: 12))
                .foregroundColor(isError ? AppTokens.Colors.Semantic.textCritical : AppTokens.Colors.Semantic.textSuccess)

            Text(message)
                .textStyle(AppText.caption)
                .foregroundColor(isError ? AppTokens.Colors.Semantic.textCritical : AppTokens.Colors.Semantic.textSuccess)
        }
    }

    private var iconColor: Color {
        switch state {
        case .disabled:
            return AppTokens.Colors.Semantic.textDisabled
        case .error:
            return AppTokens.Colors.Semantic.textCritical
        case .success:
            return AppTokens.Colors.Semantic.textSuccess
        case .focused:
            return AppTokens.Colors.Semantic.textInfo
        case .normal:
            return AppTokens.Colors.Semantic.textSecondary
        }
    }
}

// MARK: - Preview

#Preview("Text Fields") {
    VStack(spacing: 24) {
        AppTextField(
            title: "Email",
            placeholder: "Enter your email",
            text: .constant(""),
            leadingIcon: "envelope"
        )

        AppTextField(
            title: "Password",
            placeholder: "Enter your password",
            text: .constant(""),
            isSecure: true,
            leadingIcon: "lock"
        )

        AppTextField(
            placeholder: "Search",
            text: .constant(""),
            leadingIcon: "magnifyingglass"
        )

        AppTextField(
            title: "Error State",
            placeholder: "Enter text",
            text: .constant("Invalid input"),
            errorMessage: "This field is required"
        )

        AppTextField(
            title: "Success State",
            placeholder: "Enter text",
            text: .constant("Valid input"),
            successMessage: "Looks good!"
        )

        AppTextField(
            title: "Disabled",
            placeholder: "Disabled field",
            text: .constant(""),
            isDisabled: true
        )
    }
    .padding()
}

#Preview("Sizes") {
    VStack(spacing: 24) {
        AppTextField(
            title: "Small",
            placeholder: "Small text field",
            text: .constant(""),
            size: .small,
            leadingIcon: "envelope"
        )

        AppTextField(
            title: "Medium",
            placeholder: "Medium text field",
            text: .constant(""),
            size: .medium,
            leadingIcon: "envelope"
        )

        AppTextField(
            title: "Large",
            placeholder: "Large text field",
            text: .constant(""),
            size: .large,
            leadingIcon: "envelope"
        )
    }
    .padding()
}
