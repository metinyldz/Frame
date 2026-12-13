//
//  CastDetailHeroView.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import SwiftUI

struct CastDetailHeroView: View {
    private enum Layout {
        static let height: CGFloat = 450
        static let borderWidth: CGFloat = 1
        static let borderOpacity: Double = 0.06
        static let headCenterXRatio: CGFloat = 0.50
        static let headCenterYRatio: CGFloat = 0.40
        static let headRadiusRatio: CGFloat = 0.17
        static let svgDiagonalDivisor: CGFloat = 2
        static let shoulderRadiusXRatio: CGFloat = 0.37
        static let shoulderRadiusYRatio: CGFloat = 0.36
        static let silhouetteColor = Color(red: 196 / 255, green: 200 / 255, blue: 207 / 255)
        static let gradientClearEndLocation: CGFloat = 0.55
        static let gradientMidLocation: CGFloat = 0.88
        static let gradientMidOpacity: Double = 0.88
    }

    let profileImageURL: URL?

    var body: some View {
        // TODO: Load real profile image from profileImageURL when available
        Canvas { context, size in
            context.fill(
                Path(CGRect(origin: .zero, size: size)),
                with: .color(AppColor.backgrounds.fill)
            )

            let normalizedLength = hypot(size.width, size.height) / sqrt(Layout.svgDiagonalDivisor)
            let headRadius = normalizedLength * Layout.headRadiusRatio
            let centerX = size.width * Layout.headCenterXRatio
            let headCenterY = size.height * Layout.headCenterYRatio

            let headRect = CGRect(
                x: centerX - headRadius,
                y: headCenterY - headRadius,
                width: headRadius * 2,
                height: headRadius * 2
            )
            context.fill(
                Path(ellipseIn: headRect),
                with: .color(Layout.silhouetteColor)
            )

            let shoulderRx = size.width * Layout.shoulderRadiusXRatio
            let shoulderRy = size.height * Layout.shoulderRadiusYRatio
            let shoulderRect = CGRect(
                x: centerX - shoulderRx,
                y: size.height - shoulderRy,
                width: shoulderRx * 2,
                height: shoulderRy * 2
            )
            context.fill(
                Path(ellipseIn: shoulderRect),
                with: .color(Layout.silhouetteColor)
            )
        }
        .containerRelativeFrame(.horizontal)
        .frame(height: Layout.height)
        .clipped()
        .overlay {
            Rectangle()
                .strokeBorder(
                    AppColor.text.textPrimary.opacity(Layout.borderOpacity),
                    lineWidth: Layout.borderWidth
                )
        }
        .overlay {
            LinearGradient(
                stops: [
                    .init(color: AppColor.backgrounds.background.opacity(0), location: 0),
                    .init(color: AppColor.backgrounds.background.opacity(0), location: Layout.gradientClearEndLocation),
                    .init(color: AppColor.backgrounds.background.opacity(Layout.gradientMidOpacity), location: Layout.gradientMidLocation),
                    .init(color: AppColor.backgrounds.background, location: 1)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
        }
        .accessibilityHidden(true)
    }
}

#Preview {
    CastDetailHeroView(profileImageURL: nil)
}
