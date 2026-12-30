//
//  SearchResultRowView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI
import UIKit

struct SearchResultRowView: View {
    private enum Layout {
        static let ratingStarSize: CGFloat = 14
        static let ratingTopSpacing: CGFloat = 2
        static let chevronSize: CGFloat = 12
        static let singleLineLimit: Int = 1
        static let chevronColor = Color(
            light: UIColor(red: 0xA4 / 255.0, green: 0xA8 / 255.0, blue: 0xB0 / 255.0, alpha: 1.0),
            dark: UIColor(red: 0x5E / 255.0, green: 0x62 / 255.0, blue: 0x6B / 255.0, alpha: 1.0)
        )
    }

    let item: SearchResultItem

    var body: some View {
        HStack(spacing: Constants.Spacing.md) {
            SearchResultThumbnailView(type: item.type)

            VStack(alignment: .leading, spacing: Constants.Spacing.xxs) {
                Text(verbatim: item.title)
                    .font(AppFont.heading12Semibold.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .lineLimit(Layout.singleLineLimit)

                Text(verbatim: item.subtitle)
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .lineLimit(Layout.singleLineLimit)

                if let rate = item.rate, !rate.isEmpty {
                    HStack(spacing: Constants.Spacing.xxs) {
                        AppIcon.icons.starFill
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                            .frame(width: Layout.ratingStarSize, height: Layout.ratingStarSize)
                            .foregroundStyle(AppColor.accent.accent)
                            .accessibilityHidden(true)

                        Text(verbatim: rate)
                            .font(AppFont.linkBold.font)
                            .monospacedDigit()
                            .foregroundStyle(AppColor.text.textPrimary)
                    }
                    .padding(.top, Layout.ratingTopSpacing)
                }
            }
            .alignmentGuide(.listRowSeparatorLeading) { dimensions in
                dimensions[.leading]
            }

            Spacer(minLength: Constants.Spacing.xs)

            AppIcon.icons.chevronRight
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.chevronSize, height: Layout.chevronSize)
                .foregroundStyle(Layout.chevronColor)
                .accessibilityHidden(true)
        }
        .padding(.vertical, Constants.Spacing.xxs)
    }
}

#Preview {
    SearchResultRowView(
        item: SearchResultItem(
            id: 0,
            type: .movie,
            title: "Son Fener",
            subtitle: "Film · 2025 · Gizem, Gerilim",
            rate: "7,9"
        )
    )
    .padding()
    .background(AppColor.backgrounds.surface)
}
