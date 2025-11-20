# BeatTheStock Design System

A comprehensive design system built following the Aurora design principles from NordVPN, adapted for iOS and BeatTheStock branding.

## 📁 Structure

```
DesignSystem/
├── Foundation/
│   └── AppTokens.swift          # Design tokens (colors, typography, spacing, etc.)
├── Components/
│   ├── Button/
│   │   ├── AppButtonConfiguration.swift
│   │   └── AppButtonStyle.swift
│   └── TextField/
│       ├── AppTextFieldConfiguration.swift
│       └── AppTextField.swift
└── README.md
```

## 🎨 Design Tokens

### Colors

#### Core Colors
- **Brand Colors**: `redOrange`, `white`, `black`, `darkGreen`, `darkCharcoal`, `lightGray`
- **Additional**: `lightBlue`, `red`, `blue`, `gray`, `green`
- **Neutral Palette**: `neutral0` through `neutral1000`

#### Semantic Colors
Automatically adapt to light/dark mode:
- **Background**: `bgPrimary`, `bgSecondary`, `bgAccent`, `bgSuccess`, `bgCritical`, etc.
- **Border**: `borderPrimary`, `borderInput`, `borderAccent`, `borderSuccess`, etc.
- **Text**: `textPrimary`, `textSecondary`, `textAccent`, `textCritical`, etc.

### Typography

#### Font Sizes
- `xs`: 12pt
- `sm`: 14pt
- `md`: 16pt (base)
- `lg`: 18pt
- `xl`: 20pt
- `xxl`: 24pt
- `xxxl`: 28pt
- `display`: 34pt

#### Text Styles
Pre-configured text styles with proper line heights:
- `AppText.display`
- `AppText.h1`, `h2`, `h3`
- `AppText.body`, `bodyLarge`, `bodySmall`
- `AppText.bodyMedium`, `bodySemibold`
- `AppText.caption`
- `AppText.button`, `buttonSmall`

### Spacing
- `xxs`: 2pt
- `xs`: 4pt
- `sm`: 8pt
- `md`: 12pt
- `lg`: 16pt
- `xl`: 20pt
- `xxl`: 24pt
- `xxxl`: 32pt
- `huge`: 48pt

### Border Radius
- `none`: 0
- `xs`: 4pt
- `sm`: 8pt
- `md`: 12pt
- `lg`: 16pt
- `xl`: 20pt
- `xxl`: 24pt
- `full`: 9999pt (pill shape)

### Border Width
- `none`: 0
- `thin`: 0.5pt
- `normal`: 1pt
- `medium`: 1.5pt
- `thick`: 2pt

### Shadows
- `none`, `sm`, `md`, `lg`, `xl`

### Animations
- `fast`: 0.15s
- `normal`: 0.25s
- `slow`: 0.35s
- `spring`: Spring animation

## 🔘 Components

### AppButton

A flexible button component with multiple variants, appearances, and sizes.

#### Usage

```swift
// Primary filled button
AppButton("Login", variant: .primary, size: .large) {
    // Action
}

// Success outline button
AppButton("Submit", variant: .success, appearance: .outline) {
    // Action
}

// Ghost button
AppButton("Cancel", variant: .secondary, appearance: .ghost) {
    // Action
}

// With loading state
AppButton("Processing...", isLoading: true) {
    // Action
}

// Disabled state
AppButton("Submit", isDisabled: !isFormValid) {
    // Action
}
```

#### Variants
- `primary`: Red-orange brand color
- `secondary`: Neutral color
- `success`: Dark green
- `critical`: Red error color
- `ghost`: Transparent background

#### Appearances
- `fill`: Solid background
- `outline`: Border only
- `ghost`: Transparent with minimal styling

#### Sizes
- `small`: 36pt height
- `medium`: 44pt height
- `large`: 52pt height

### AppTextField

A sophisticated text field component with built-in validation states, icons, and secure text support.

#### Usage

```swift
// Basic text field
AppTextField(
    title: "Email",
    placeholder: "name@example.com",
    text: $email,
    leadingIcon: "envelope"
)

// Secure password field
AppTextField(
    title: "Password",
    placeholder: "Enter password",
    text: $password,
    isSecure: true,
    leadingIcon: "lock"
)

// With error message
AppTextField(
    title: "Username",
    placeholder: "Enter username",
    text: $username,
    errorMessage: "This field is required"
)

// With success message
AppTextField(
    title: "Email",
    placeholder: "Enter email",
    text: $email,
    successMessage: "Email is valid"
)

// Custom keyboard type
AppTextField(
    placeholder: "Phone",
    text: $phone,
    keyboardType: .phone,
    leadingIcon: "phone"
)
```

#### Features
- **Secure Text**: Built-in eye icon toggle for passwords
- **Icons**: Leading and trailing icon support
- **Validation States**: Error, success, focused, disabled
- **Helper Text**: Error and success messages with icons
- **Keyboard Types**: Email, numeric, phone, URL
- **Sizes**: Small, medium, large

## 📝 Best Practices

### 1. Use Semantic Colors

```swift
// ✅ Good
.foregroundColor(AppTokens.Colors.Semantic.textPrimary)
.background(AppTokens.Colors.Semantic.bgPrimary)

// ❌ Avoid
.foregroundColor(AppTokens.Colors.Core.darkCharcoal)
```

### 2. Use Text Styles

```swift
// ✅ Good
Text("Heading")
    .textStyle(AppText.h1)

// ❌ Avoid
Text("Heading")
    .font(.system(size: 28, weight: .bold))
```

### 3. Use Spacing Tokens

```swift
// ✅ Good
.padding(AppTokens.Spacing.lg)
.spacing(AppTokens.Spacing.md)

// ❌ Avoid
.padding(16)
.spacing(12)
```

### 4. Use Components

```swift
// ✅ Good
AppButton("Submit", variant: .success) { }
AppTextField(title: "Email", placeholder: "Enter email", text: $email)

// ❌ Avoid
Button(action: { }) {
    Text("Submit")
        .padding()
        .background(Color.green)
        .cornerRadius(8)
}
```

## 🎯 Examples

### Login Screen
```swift
VStack(spacing: AppTokens.Spacing.xxl) {
    // Header
    Text("Welcome")
        .textStyle(AppText.h1)
        .foregroundColor(AppTokens.Colors.Semantic.textPrimary)

    // Form
    VStack(spacing: AppTokens.Spacing.lg) {
        AppTextField(
            title: "Email",
            placeholder: "name@example.com",
            text: $email,
            keyboardType: .email,
            leadingIcon: "envelope"
        )

        AppTextField(
            title: "Password",
            placeholder: "Enter password",
            text: $password,
            isSecure: true,
            leadingIcon: "lock"
        )
    }

    // Actions
    AppButton("Log In", variant: .success, size: .large) {
        handleLogin()
    }
}
.padding(AppTokens.Spacing.xxl)
.background(AppTokens.Colors.Semantic.bgPrimary)
```

## 🌗 Dark Mode Support

All semantic colors automatically adapt to light and dark modes. Use semantic colors instead of core colors for automatic theme support.

```swift
// Automatically adapts to light/dark mode
AppTokens.Colors.Semantic.textPrimary
AppTokens.Colors.Semantic.bgPrimary
AppTokens.Colors.Semantic.borderPrimary
```

## 🎨 Color Palette

### Brand Colors (Core)
- **Red Orange**: #FF3D03
- **Dark Green**: #01603B
- **Dark Charcoal**: #223430
- **Light Gray**: #AEB6B4
- **Light Blue**: #F5F9FF
- **Red**: #F04343
- **Blue**: #1E6FF5
- **Gray**: #7B8BA3
- **Green**: #158F40

## 📦 Adding New Components

When creating new components, follow this pattern:

1. Create a Configuration file (e.g., `AppCardConfiguration.swift`)
2. Define variants, sizes, and states
3. Create the main component file
4. Include preview examples
5. Document usage in this README

## 🚀 Migration Guide

To migrate existing views to the design system:

1. Replace color references:
   - `.appWhite` → `AppTokens.Colors.Semantic.bgPrimary`
   - `.appDarkGreen` → `AppTokens.Colors.Core.darkGreen`

2. Replace typography:
   - `.font(.title)` → `.textStyle(AppText.h1)`
   - `.font(.body)` → `.textStyle(AppText.body)`

3. Replace spacing:
   - `.padding(16)` → `.padding(AppTokens.Spacing.lg)`

4. Use components:
   - Replace custom buttons with `AppButton`
   - Replace text fields with `AppTextField`

## 📚 Additional Resources

- [Aurora Design System](https://aurora-appkit.nonmountain.net/)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
