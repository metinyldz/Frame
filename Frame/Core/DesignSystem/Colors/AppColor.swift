//
//  AppColor.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
 
enum AppColor {
    enum backgrounds {
        static let background = Color(.frameBackground)
        static let surface = Color(.frameSurface)
        static let fill = Color(.frameFill)
    }
 
    enum text {
        static let textPrimary = Color(.framePrimaryText)
        static let textSecondary = Color(.frameSecondaryText)
    }
 
    enum accent {
        static let accent = Color(.frameAccent)
        static let accentInk = Color(.frameAccentInk)
        static let onAccent = Color(.frameOnAccent)
    }
 
    enum lines {
        static let separator = Color(.frameSeparator)
    }

    static let shadow = Color(.frameShadow)
}
 
