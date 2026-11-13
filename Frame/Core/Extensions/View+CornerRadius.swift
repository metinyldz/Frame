//
//  View+CornerRadius.swift
//  Frame
//
//  Created by Metin Yıldız on 13.11.2026.
//

import SwiftUI

struct CornerRadiusModifier: ViewModifier {
    /// The radius used to round the corners of the view.
    let radius: CGFloat

    /// The style of the rounded corners (circular or continuous).
    let style: RoundedCornerStyle

    /// Creates the modified view by clipping it to a rounded rectangle.
    ///
    /// - Parameter content: The view content to which the modifier is applied.
    /// - Returns: A view clipped to a rounded rectangle with the given radius and style.
    func body(content: Content) -> some View {
        content.clipShape(RoundedRectangle(cornerRadius: radius, style: style))
    }
}

extension View {
    /// Rounds the corners of the view. Replacement for the deprecated `cornerRadius(_:)`.
    ///
    /// - Parameters:
    ///   - radius: The corner radius.
    ///   - style: The corner style. Defaults to `.continuous`.
    func roundedCorners(_ radius: CGFloat, style: RoundedCornerStyle = .continuous) -> some View {
        self.modifier(CornerRadiusModifier(radius: radius, style: style))
    }
}
