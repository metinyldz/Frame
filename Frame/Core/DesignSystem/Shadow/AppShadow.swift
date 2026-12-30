//
//  AppShadow.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
import UIKit
 
enum AppShadow {
    private static func shadowColor(lightOpacity: CGFloat, darkOpacity: CGFloat) -> Color {
        let baseColor = UIColor(resource: .frameShadow)
        return Color(uiColor: UIColor { traitCollection in
            let opacity = traitCollection.userInterfaceStyle == .dark ? darkOpacity : lightOpacity
            return baseColor.resolvedColor(with: traitCollection).withAlphaComponent(opacity)
        })
    }

    enum poster {
        enum contact {
            static let color = AppShadow.shadowColor(lightOpacity: 0.06, darkOpacity: 0.18)
            static let radius: CGFloat = 2
            static let x: CGFloat = 0
            static let y: CGFloat = 1
        }
 
        enum ambient {
            static let color = AppShadow.shadowColor(lightOpacity: 0.08, darkOpacity: 0.24)
            static let radius: CGFloat = 20
            static let x: CGFloat = 0
            static let y: CGFloat = 8
        }
    }

    enum detailPoster {
        enum contact {
            static let color = AppShadow.shadowColor(lightOpacity: 0.08, darkOpacity: 0.24)
            static let radius: CGFloat = 4
            static let x: CGFloat = 0
            static let y: CGFloat = 2
        }

        enum ambient {
            static let color = AppShadow.shadowColor(lightOpacity: 0.18, darkOpacity: 0.50)
            static let radius: CGFloat = 28
            static let x: CGFloat = 0
            static let y: CGFloat = 12
        }
    }

    enum ratingBadge {
        static let color = AppShadow.shadowColor(lightOpacity: 0.12, darkOpacity: 0.36)
        static let radius: CGFloat = 3
        static let x: CGFloat = 0
        static let y: CGFloat = 1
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

    func detailPosterShadow() -> some View {
        self
            .shadow(color: AppShadow.detailPoster.contact.color,
                    radius: AppShadow.detailPoster.contact.radius,
                    x: AppShadow.detailPoster.contact.x,
                    y: AppShadow.detailPoster.contact.y)
            .shadow(color: AppShadow.detailPoster.ambient.color,
                    radius: AppShadow.detailPoster.ambient.radius,
                    x: AppShadow.detailPoster.ambient.x,
                    y: AppShadow.detailPoster.ambient.y)
    }

    func ratingBadgeShadow() -> some View {
        self
            .shadow(color: AppShadow.ratingBadge.color,
                    radius: AppShadow.ratingBadge.radius,
                    x: AppShadow.ratingBadge.x,
                    y: AppShadow.ratingBadge.y)
    }
}
