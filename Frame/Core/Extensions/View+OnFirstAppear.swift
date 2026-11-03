//
//  View+OnFirstAppear.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct FirstAppearModifier: ViewModifier {
    /// The action to perform when the view appears for the first time.
    let action: () -> Void

    /// A flag indicating whether the view has already appeared.
    @State private var hasAppeared = false

    /// Creates the modified view by adding first-appearance tracking behavior.
    ///
    /// - Parameter content: The view content to which the modifier is applied.
    /// - Returns: A view that executes the action only on its first appearance.
    func body(content: Content) -> some View {
        content.onAppear {
            guard !hasAppeared else { return }
            hasAppeared = true
            action()
        }
    }
}

extension View {
    func onFirstAppear(perform action: @escaping () -> Void) -> some View {
        self.modifier(FirstAppearModifier(action: action))
    }
}
