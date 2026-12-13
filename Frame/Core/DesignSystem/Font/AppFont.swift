//
//  AppFont.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
 
enum AppFont {
    enum Weight: Int, CaseIterable, Sendable {
        case ultraLight = 100
        case thin = 200
        case light = 300
        case regular = 400
        case medium = 500
        case semibold = 600
        case bold = 700
        case extraBold = 800
        case black = 900

        /// Alias for Extra Light (200) in CSS and design tools.
        static let extraLight: Self = .thin
        /// Alias for Apple / SwiftUI Heavy (800).
        static let heavy: Self = .extraBold

        var displayName: String {
            switch self {
            case .ultraLight: "ultraLight"
            case .thin: "thin / extraLight"
            case .light: "light"
            case .regular: "regular"
            case .medium: "medium"
            case .semibold: "semibold"
            case .bold: "bold"
            case .extraBold: "extraBold / heavy"
            case .black: "black"
            }
        }

        var fontWeight: Font.Weight {
            switch self {
            case .ultraLight: .ultraLight
            case .thin: .thin
            case .light: .light
            case .regular: .regular
            case .medium: .medium
            case .semibold: .semibold
            case .bold: .bold
            case .extraBold: .heavy
            case .black: .black
            }
        }
    }

    struct Style: Sendable {
        let size: CGFloat
        let lineHeight: CGFloat
        let weight: Font.Weight
        let trackingEm: CGFloat
        let isUppercase: Bool
        private let baseFont: Font

        init(
            size: CGFloat,
            lineHeight: CGFloat,
            weight: Weight,
            baseFont: Font,
            trackingEm: CGFloat = 0,
            isUppercase: Bool = false
        ) {
            self.size = size
            self.lineHeight = lineHeight
            self.weight = weight.fontWeight
            self.trackingEm = trackingEm
            self.isUppercase = isUppercase
            self.baseFont = baseFont
        }

        var font: Font {
            baseFont.weight(weight)
        }

        func font(_ weight: Weight) -> Font {
            baseFont.weight(weight.fontWeight)
        }

        /// SwiftUI point tracking calculated from `size * trackingEm`.
        var tracking: CGFloat {
            AppFont.tracking(em: trackingEm, size: size)
        }

        /// Calculates SwiftUI point tracking for a custom `em` value using this style's `size`.
        func tracking(em: CGFloat) -> CGFloat {
            AppFont.tracking(em: em, size: size)
        }
    }

    static func system(
        size: CGFloat,
        weight: Weight = .regular,
        design: Font.Design = .default
    ) -> Font {
        .system(size: size, weight: weight.fontWeight, design: design)
    }

    /// Converts an `em`-based letter-spacing value (e.g. `-0.02`) into SwiftUI points for the given font size.
    static func tracking(em: CGFloat, size: CGFloat) -> CGFloat {
        size * em
    }

    // MARK: - Base Styles

    static let largeTitle = Style(size: 34, lineHeight: 41, weight: .bold, baseFont: .largeTitle)
    static let title1 = Style(size: 28, lineHeight: 34, weight: .bold, baseFont: .title)
    static let title2 = Style(size: 22, lineHeight: 28, weight: .bold, baseFont: .title2)
    static let title3 = Style(size: 20, lineHeight: 25, weight: .semibold, baseFont: .title3)
    static let headline = Style(size: 17, lineHeight: 22, weight: .semibold, baseFont: .headline)
    static let body = Style(size: 17, lineHeight: 22, weight: .regular, baseFont: .body)
    static let subheadline = Style(size: 15, lineHeight: 20, weight: .regular, baseFont: .subheadline)
    static let footnote = Style(size: 13, lineHeight: 18, weight: .regular, baseFont: .footnote)
    static let caption = Style(size: 12, lineHeight: 16, weight: .regular, baseFont: .caption)

    // MARK: - Extended Styles

    static let display = Style(size: 40, lineHeight: 48, weight: .heavy, baseFont: .system(size: 40), trackingEm: -0.025)
    static let largeTitleHeavy = Style(size: 34, lineHeight: 41, weight: .heavy, baseFont: .largeTitle, trackingEm: -0.02)
    static let title1Heavy = Style(size: 28, lineHeight: 34, weight: .heavy, baseFont: .title, trackingEm: -0.02)
    static let bodyLong = Style(size: 17, lineHeight: 24, weight: .regular, baseFont: .body)
    static let subheadlineMedium = Style(size: 15, lineHeight: 20, weight: .medium, baseFont: .subheadline)
    static let subheadlineSemibold = Style(size: 15, lineHeight: 20, weight: .semibold, baseFont: .subheadline)
    static let subheadlineBold = Style(size: 15, lineHeight: 20, weight: .bold, baseFont: .subheadline)
    static let footnoteMedium = Style(size: 13, lineHeight: 18, weight: .medium, baseFont: .footnote)
    static let footnoteSemibold = Style(size: 13, lineHeight: 18, weight: .semibold, baseFont: .footnote)
    static let eyebrow = Style(size: 13, lineHeight: 18, weight: .semibold, baseFont: .footnote, trackingEm: 0.08, isUppercase: true)
    static let captionMedium = Style(size: 12, lineHeight: 16, weight: .medium, baseFont: .caption)
    static let captionBold = Style(size: 12, lineHeight: 16, weight: .bold, baseFont: .caption)
    static let wordmark = Style(size: 13, lineHeight: 16, weight: .heavy, baseFont: .system(size: 13), trackingEm: 0.2, isUppercase: true)
}
