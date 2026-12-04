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
        private let baseFont: Font

        init(size: CGFloat, lineHeight: CGFloat, weight: Weight, baseFont: Font) {
            self.size = size
            self.lineHeight = lineHeight
            self.weight = weight.fontWeight
            self.baseFont = baseFont
        }

        var font: Font {
            baseFont.weight(weight)
        }

        func font(_ weight: Weight) -> Font {
            baseFont.weight(weight.fontWeight)
        }
    }

    static func system(
        size: CGFloat,
        weight: Weight = .regular,
        design: Font.Design = .default
    ) -> Font {
        .system(size: size, weight: weight.fontWeight, design: design)
    }

    static let largeTitle = Style(size: 34, lineHeight: 41, weight: .bold, baseFont: .largeTitle)
    static let title1 = Style(size: 28, lineHeight: 34, weight: .bold, baseFont: .title)
    static let title2 = Style(size: 22, lineHeight: 28, weight: .bold, baseFont: .title2)
    static let title3 = Style(size: 20, lineHeight: 25, weight: .semibold, baseFont: .title3)
    static let headline = Style(size: 17, lineHeight: 22, weight: .semibold, baseFont: .headline)
    static let body = Style(size: 17, lineHeight: 22, weight: .regular, baseFont: .body)
    static let subheadline = Style(size: 15, lineHeight: 20, weight: .regular, baseFont: .subheadline)
    static let footnote = Style(size: 13, lineHeight: 18, weight: .regular, baseFont: .footnote)
    static let caption = Style(size: 12, lineHeight: 16, weight: .regular, baseFont: .caption)
}
