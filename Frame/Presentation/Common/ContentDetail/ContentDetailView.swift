//
//  ContentDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct ContentDetailView: View {
    var year: String
    var duration: String
    
    private enum Layout {
        static let ratingBadgeSpacing: CGFloat = 3
        static let ratingStarSize: CGFloat = 13
        static let ratingBadgeHorizontalPadding: CGFloat = 7
    }
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: .zero) {
                contentHeader
            }
        }
    }
    
    private var contentHeader: some View {
        VStack(spacing: .zero) {
            HStack(spacing: 16.0) {
                RoundedRectangle(cornerRadius: 12.0)
                    .frame(width: 120, height: 180)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .padding(.top, 130)

                VStack(spacing: .zero) {
                    Spacer(minLength: 90)

                    Text(verbatim: "Kum Saati")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(AppColor.text.textPrimary)
                        .font(AppFont.title1Heavy.font)
                        .lineLimit(1)

                    Text(verbatim: "\(year) · \(duration)")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(AppColor.text.textSecondary)
                        .lineLimit(1)

                    HStack(spacing: 4) {
                        ratingBadge
                    }
                }
            }
        }
        .padding(.horizontal, 16)
    }
    
    private var ratingBadge: some View {
        HStack(spacing: Layout.ratingBadgeSpacing) {
            AppIcon.icons.starFill
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.ratingStarSize, height: Layout.ratingStarSize)
                .foregroundStyle(AppColor.accent.accent)
                .accessibilityHidden(true)

            Text(verbatim: "8,4 / 10 · TMDB")
                .font(AppFont.captionBold.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .foregroundStyle(AppColor.text.textPrimary)

            Spacer()
        }
        .frame(height: Constants.Size.ratingBadgeHeight)
    }
}

#Preview {
    ContentDetailView(year: "2026", duration: "2 sa 18 dk")
}
