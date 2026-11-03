//
//  AppShadow.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
 
enum AppShadow {
    enum poster {
        enum contact {
            static let color = Color(.framePrimaryText).opacity(0.06)
            static let radius: CGFloat = 2
            static let x: CGFloat = 0
            static let y: CGFloat = 1
        }
 
        enum ambient {
            static let color = Color(.framePrimaryText).opacity(0.08)
            static let radius: CGFloat = 20
            static let x: CGFloat = 0
            static let y: CGFloat = 8
        }
    }
}
 
extension View {
    func posterShadow() -> some View {
        self
            .shadow(color: AppShadow.poster.contact.color,
                    radius: AppShadow.poster.contact.radius,
                    x: AppShadow.poster.contact.x,
                    y: AppShadow.poster.contact.y)
            .shadow(color: AppShadow.poster.ambient.color,
                    radius: AppShadow.poster.ambient.radius,
                    x: AppShadow.poster.ambient.x,
                    y: AppShadow.poster.ambient.y)
    }
}
