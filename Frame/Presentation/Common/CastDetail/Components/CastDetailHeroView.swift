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
        static let placeholderIconSize: CGFloat = 136
        static let placeholderIconOpacity: Double = 0.3
        static let gradientClearEndLocation: CGFloat = 0.55
        static let gradientMidLocation: CGFloat = 0.88
        static let gradientMidOpacity: Double = 0.88
    }

    let profileImageURL: URL?

    var body: some View {
        ZStack {
            AppColor.backgrounds.fill

            // TODO: Load real profile image from profileImageURL when available
            Image(systemName: "person.fill")
                .resizable()
                .scaledToFit()
                .frame(width: Layout.placeholderIconSize, height: Layout.placeholderIconSize)
                .foregroundStyle(AppColor.text.textSecondary.opacity(Layout.placeholderIconOpacity))
        }
        .frame(maxWidth: .infinity)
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
