//
//  Constants.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
 
enum Constants {
    enum CornerRadius {
        static let segment: CGFloat = 9
        static let poster: CGFloat = 12
        static let card: CGFloat = 14
        static let hero: CGFloat = 20
        static let pill: CGFloat = 9999
    }
 
    enum Spacing {
        static let xxs: CGFloat = 4
        static let xs: CGFloat = 8
        static let sm: CGFloat = 12
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 40
        static let screenHorizontal: CGFloat = 16
    }
 
    enum Size {
        // Design reference screen (iPhone 17, 402x874), not for layout
        static let screenWidth: CGFloat = 402
        static let screenHeight: CGFloat = 874
 
        // Controls
        static let minTapTarget: CGFloat = 44
        static let iconButton: CGFloat = 44
        static let buttonHeight: CGFloat = 50
        static let searchFieldHeight: CGFloat = 36
        static let chipHeight: CGFloat = 30
        static let segmentedHeight: CGFloat = 32
        static let ratingBadgeHeight: CGFloat = 22
 
        // Tab bar
        static let tabBarHeight: CGFloat = 49
        static let tabBarTotalHeight: CGFloat = 83 // home indicator dahil
 
        // Posters
        static let posterAspectRatio: CGFloat = 2 / 3
        static let thumbnailWidth: CGFloat = 56
        static let thumbnailHeight: CGFloat = 84
        static let featuredCardHeight: CGFloat = 460
    }
 
    enum FontSize {
        static let tabLabel: CGFloat = 10
        static let caption: CGFloat = 12
        static let footnote: CGFloat = 13
        static let subheadline: CGFloat = 15
        static let body: CGFloat = 17
        static let title3: CGFloat = 20
        static let title2: CGFloat = 22
        static let title1: CGFloat = 28
        static let largeTitle: CGFloat = 34
    }
 
    enum LineHeight {
        static let footnote: CGFloat = 18
        static let subheadline: CGFloat = 20
        static let body: CGFloat = 22
        static let title3: CGFloat = 25
        static let title2: CGFloat = 28
        static let title1: CGFloat = 34
        static let largeTitle: CGFloat = 41
    }
}
