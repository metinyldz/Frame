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

    enum detailPoster {
        enum contact {
            static let color = Color(.framePrimaryText).opacity(0.08)
            static let radius: CGFloat = 4
            static let x: CGFloat = 0
            static let y: CGFloat = 2
        }

        enum ambient {
            static let color = Color(.framePrimaryText).opacity(0.18)
            static let radius: CGFloat = 28
            static let x: CGFloat = 0
            static let y: CGFloat = 12
        }
    }

    enum floatingButton {
        static let color = Color(.framePrimaryText).opacity(0.18)
        static let radius: CGFloat = 3
        static let x: CGFloat = 0
        static let y: CGFloat = 1
    }

    enum ratingBadge {
        static let color = Color.black.opacity(0.12)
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

    func floatingButtonShadow() -> some View {
        self
            .shadow(color: AppShadow.floatingButton.color,
                    radius: AppShadow.floatingButton.radius,
                    x: AppShadow.floatingButton.x,
                    y: AppShadow.floatingButton.y)
    }

    func ratingBadgeShadow() -> some View {
        self
            .shadow(color: AppShadow.ratingBadge.color,
                    radius: AppShadow.ratingBadge.radius,
                    x: AppShadow.ratingBadge.x,
                    y: AppShadow.ratingBadge.y)
    }
}
