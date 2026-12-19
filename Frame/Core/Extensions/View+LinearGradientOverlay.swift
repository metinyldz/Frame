//
//  View+LinearGradientOverlay.swift
//  Frame
//
//  Created by Metin Yıldız on 19.12.2026.
//

import SwiftUI

struct LinearGradientOverlayModifier: ViewModifier {
    /// The gradient rendered over the view.
    let gradient: Gradient

    /// The starting point of the linear gradient.
    let startPoint: UnitPoint

    /// The ending point of the linear gradient.
    let endPoint: UnitPoint

    /// Creates the modified view by overlaying a linear gradient.
    ///
    /// - Parameter content: The view content to which the modifier is applied.
    /// - Returns: A view with the configured linear gradient overlaid on top.
    func body(content: Content) -> some View {
        content.overlay {
            LinearGradient(
                gradient: gradient,
                startPoint: startPoint,
                endPoint: endPoint
            )
        }
    }
}

extension View {
    /// Overlays a linear gradient defined by explicit stops.
    ///
    /// - Parameters:
    ///   - stops: The gradient stops defining colors and their locations.
    ///   - startPoint: The starting point of the gradient. Defaults to `.top`.
    ///   - endPoint: The ending point of the gradient. Defaults to `.bottom`.
    func linearGradientOverlay(
        stops: [Gradient.Stop],
        startPoint: UnitPoint = .top,
        endPoint: UnitPoint = .bottom
    ) -> some View {
        self.modifier(
            LinearGradientOverlayModifier(
                gradient: Gradient(stops: stops),
                startPoint: startPoint,
                endPoint: endPoint
            )
        )
    }

    /// Overlays a linear gradient evenly distributed across the given colors.
    ///
    /// - Parameters:
    ///   - colors: The colors of the gradient in order.
    ///   - startPoint: The starting point of the gradient. Defaults to `.top`.
    ///   - endPoint: The ending point of the gradient. Defaults to `.bottom`.
    func linearGradientOverlay(
        colors: [Color],
        startPoint: UnitPoint = .top,
        endPoint: UnitPoint = .bottom
    ) -> some View {
        self.modifier(
            LinearGradientOverlayModifier(
                gradient: Gradient(colors: colors),
                startPoint: startPoint,
                endPoint: endPoint
            )
        )
    }
}
