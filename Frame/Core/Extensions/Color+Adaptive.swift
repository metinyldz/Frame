//
//  Color+Adaptive.swift
//  Frame
//
//  Created by Metin Yıldız on 30.12.2026.
//

import SwiftUI
import UIKit

extension UIColor {
    convenience init(light: UIColor, dark: UIColor) {
        self.init { traitCollection in
            traitCollection.userInterfaceStyle == .dark ? dark : light
        }
    }
}

extension Color {
    init(light: UIColor, dark: UIColor) {
        self.init(uiColor: UIColor(light: light, dark: dark))
    }
}
