//
//  View+ScrollIfNeeded.swift
//  Frame
//
//  Created by Metin Yıldız on 27.12.2026.
//

import SwiftUI

struct ScrollIfNeededModifier: ViewModifier {
    /// The scrollable axes evaluated for content overflow.
    let axes: Axis.Set

    /// Creates the modified view that only allows scrolling/bouncing when content exceeds its bounds.
    ///
    /// - Parameter content: The scroll view content to which the modifier is applied.
    /// - Returns: A scroll view configured with size-based bounce behavior on the given axes.
    func body(content: Content) -> some View {
        content.scrollBounceBehavior(.basedOnSize, axes: axes)
    }
}

extension View {
    /// Prevents unnecessary scrolling and bouncing when a `ScrollView`'s content already fits within its bounds.
    ///
    /// - Parameter axes: The scrollable axes to evaluate. Defaults to `.vertical`.
    func scrollIfNeeded(_ axes: Axis.Set = .vertical) -> some View {
        self.modifier(ScrollIfNeededModifier(axes: axes))
    }
}
