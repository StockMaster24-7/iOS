import SwiftUI
import Combine
import UIKit

extension View {
    func keyboardAdaptive() -> some View {
        modifier(KeyboardAdaptiveModifier())
    }
}

struct KeyboardAdaptiveModifier: ViewModifier {
    @State private var bottomInset: CGFloat = 0

    func body(content: Content) -> some View {
        content
            // Keep the system’s keyboard safe area, only add our own extra inset when needed.
            .safeAreaInset(edge: .bottom, spacing: 0) {
                Color.clear
                    .frame(height: bottomInset)
            }
            .onReceive(Publishers.keyboardIntersectionInset) { inset in
                withAnimation(.easeOut(duration: 0.25)) {
                    bottomInset = inset
                }
            }
    }
}

private extension Publishers {
    static var keyboardIntersectionInset: AnyPublisher<CGFloat, Never> {
        let change = NotificationCenter.default.publisher(for: UIResponder.keyboardWillChangeFrameNotification)
            .compactMap { notification -> CGFloat? in
                guard
                    let endFrame = notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect,
                    let window = keyWindow()
                else { return nil }

                // Convert to window coordinates and compute overlap with the bottom of the window.
                let keyboardEnd = window.convert(endFrame, from: nil)
                let overlap = max(0, window.bounds.maxY - keyboardEnd.minY)

                // Subtract the device bottom safe area to avoid double padding.
                let inset = max(0, overlap - window.safeAreaInsets.bottom)
                return inset
            }

        let hide = NotificationCenter.default.publisher(for: UIResponder.keyboardWillHideNotification)
            .map { _ in CGFloat(0) }

        return Publishers.Merge(change, hide)
            .removeDuplicates()
            .eraseToAnyPublisher()
    }

    static func keyWindow() -> UIWindow? {
        UIApplication.shared.connectedScenes
            .compactMap { $0 as? UIWindowScene }
            .flatMap { $0.windows }
            .first { $0.isKeyWindow }
    }
}
