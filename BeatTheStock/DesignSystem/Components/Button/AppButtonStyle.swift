import SwiftUI

public struct AppButtonStyle: ButtonStyle {
    private let variant: AppButtonConfiguration.Variant
    private let appearance: AppButtonConfiguration.Appearance
    private let size: AppButtonConfiguration.Size
    private let isLoading: Bool

    @Environment(\.isEnabled)
    private var isEnabled

    @State private var isHovered = false

    public init(
        variant: AppButtonConfiguration.Variant = .primary,
        appearance: AppButtonConfiguration.Appearance = .fill,
        size: AppButtonConfiguration.Size = .medium,
        isLoading: Bool = false
    ) {
        self.variant = variant
        self.appearance = appearance
        self.size = size
        self.isLoading = isLoading
    }

    public func makeBody(configuration: Configuration) -> some View {
        HStack(spacing: AppTokens.Spacing.sm) {
            if isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: appearance.textColor(for: variant, isEnabled: isEnabled)))
                    .scaleEffect(0.8)
            }

            configuration.label
                .multilineTextAlignment(.center)
        }
        .textStyle(size.textStyle)
        .foregroundColor(appearance.textColor(for: variant, isEnabled: isEnabled))
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .frame(minHeight: size.height)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: size.cornerRadius)
                .fill(backgroundColor(for: configuration))
        )
        .overlay(
            RoundedRectangle(cornerRadius: size.cornerRadius)
                .strokeBorder(
                    appearance.borderColor(for: variant, isEnabled: isEnabled),
                    lineWidth: appearance == .outline ? AppTokens.BorderWidth.medium : 0
                )
        )
        .opacity(configuration.isPressed ? 0.8 : 1.0)
        .animation(AppTokens.Animation.fast, value: configuration.isPressed)
        .animation(AppTokens.Animation.fast, value: isHovered)
        .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
    }

    private func backgroundColor(for configuration: Configuration) -> Color {
        let baseColor = appearance.backgroundColor(for: variant, isEnabled: isEnabled)

        guard isEnabled && !configuration.isPressed && isHovered else {
            return baseColor
        }

        return appearance.hoverColor(variant: variant)
    }
}

// MARK: - Button Extension

public extension View {
    func appButtonStyle(
        variant: AppButtonConfiguration.Variant = .primary,
        appearance: AppButtonConfiguration.Appearance = .fill,
        size: AppButtonConfiguration.Size = .medium,
        isLoading: Bool = false
    ) -> some View {
        self.buttonStyle(AppButtonStyle(
            variant: variant,
            appearance: appearance,
            size: size,
            isLoading: isLoading
        ))
    }
}

// MARK: - Convenience Button View

public struct AppButton: View {
    private let title: String
    private let action: () -> Void
    private let variant: AppButtonConfiguration.Variant
    private let appearance: AppButtonConfiguration.Appearance
    private let size: AppButtonConfiguration.Size
    private let isLoading: Bool
    private let isDisabled: Bool

    public init(
        _ title: String,
        variant: AppButtonConfiguration.Variant = .primary,
        appearance: AppButtonConfiguration.Appearance = .fill,
        size: AppButtonConfiguration.Size = .medium,
        isLoading: Bool = false,
        isDisabled: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.variant = variant
        self.appearance = appearance
        self.size = size
        self.isLoading = isLoading
        self.isDisabled = isDisabled
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(title)
        }
        .buttonStyle(AppButtonStyle(
            variant: variant,
            appearance: appearance,
            size: size,
            isLoading: isLoading
        ))
        .disabled(isDisabled || isLoading)
    }
}

// MARK: - Preview

#Preview("Primary Buttons") {
    VStack(spacing: 16) {
        AppButton("Primary Large", size: .large) {}
        AppButton("Primary Medium") {}
        AppButton("Primary Small", size: .small) {}
        AppButton("Loading", isLoading: true) {}
        AppButton("Disabled", isDisabled: true) {}
    }
    .padding()
}

#Preview("Button Variants") {
    VStack(spacing: 16) {
        AppButton("Primary", variant: .primary) {}
        AppButton("Secondary", variant: .secondary) {}
        AppButton("Success", variant: .success) {}
        AppButton("Critical", variant: .critical) {}
        AppButton("Ghost", variant: .ghost) {}
    }
    .padding()
}

#Preview("Button Appearances") {
    VStack(spacing: 16) {
        AppButton("Fill", appearance: .fill) {}
        AppButton("Outline", appearance: .outline) {}
        AppButton("Ghost", appearance: .ghost) {}
    }
    .padding()
}
