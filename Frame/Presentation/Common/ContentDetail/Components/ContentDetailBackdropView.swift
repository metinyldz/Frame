//
//  ContentDetailBackdropView.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import SwiftUI

struct ContentDetailBackdropView: View {
    private enum Layout {
        static let height: CGFloat = 330
        static let centerFocalPoint: CGFloat = 0.5
        static let focalPointX: CGFloat = 0.55
        static let focalPointY: CGFloat = 0.45
        static let gradientClearEndLocation: CGFloat = 0.45
        static let gradientMidLocation: CGFloat = 0.86
        static let gradientMidOpacity: Double = 0.85
    }

    let backdropURL: URL?

    var body: some View {
        GeometryReader { proxy in
            let containerWidth = proxy.size.width
            let containerHeight = proxy.size.height
            let aspectRatio = Constants.Size.posterAspectRatio
            let renderedWidth = max(containerWidth, containerHeight * aspectRatio)
            let renderedHeight = max(containerHeight, containerWidth / aspectRatio)
            let offsetX = (Layout.centerFocalPoint - Layout.focalPointX) * max(0, renderedWidth - containerWidth)
            let offsetY = (Layout.centerFocalPoint - Layout.focalPointY) * max(0, renderedHeight - containerHeight)

            // TODO: Load real backdrop image from backdropURL
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .frame(width: renderedWidth, height: renderedHeight)
                .offset(x: offsetX, y: offsetY)
                .frame(width: containerWidth, height: containerHeight)
                .clipped()
        }
        .containerRelativeFrame(.horizontal)
        .frame(height: Layout.height)
        .clipped()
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
    ContentDetailBackdropView(backdropURL: nil)
}
