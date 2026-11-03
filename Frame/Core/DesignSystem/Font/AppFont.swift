//
//  AppFont.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
 
enum AppFont {
    enum largeTitle {
        static let size: CGFloat = 34
        static let lineHeight: CGFloat = 41
        static let weight: Font.Weight = .bold
        static let font: Font = .largeTitle.bold()
    }
 
    enum title1 {
        static let size: CGFloat = 28
        static let lineHeight: CGFloat = 34
        static let weight: Font.Weight = .bold
        static let font: Font = .title.bold()
    }
 
    enum title2 {
        static let size: CGFloat = 22
        static let lineHeight: CGFloat = 28
        static let weight: Font.Weight = .bold
        static let font: Font = .title2.bold()
    }
 
    enum title3 {
        static let size: CGFloat = 20
        static let lineHeight: CGFloat = 25
        static let weight: Font.Weight = .semibold
        static let font: Font = .title3.weight(.semibold)
    }
 
    enum headline {
        static let size: CGFloat = 17
        static let lineHeight: CGFloat = 22
        static let weight: Font.Weight = .semibold
        static let font: Font = .headline
    }
 
    enum body {
        static let size: CGFloat = 17
        static let lineHeight: CGFloat = 22
        static let weight: Font.Weight = .regular
        static let font: Font = .body
    }
 
    enum subheadline {
        static let size: CGFloat = 15
        static let lineHeight: CGFloat = 20
        static let weight: Font.Weight = .regular
        static let font: Font = .subheadline
    }
 
    enum footnote {
        static let size: CGFloat = 13
        static let lineHeight: CGFloat = 18
        static let weight: Font.Weight = .regular
        static let font: Font = .footnote
    }
}
