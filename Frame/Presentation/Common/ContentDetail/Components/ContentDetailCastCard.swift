//
//  ContentDetailCastCard.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import SwiftUI

struct ContentDetailCastCard: View {
    private enum Layout {
        static let cardWidth: CGFloat = 88
        static let avatarSize: CGFloat = 80
        static let avatarRingWidth: CGFloat = 1
        static let avatarRingOpacity: Double = 0.06
        static let textSpacing: CGFloat = 1
    }

    let item: ContentDetailCastItem

    var body: some View {
        VStack(alignment: .center, spacing: Constants.Spacing.xs) {
            // TODO: Load real profile image from item.profileImageURL
            AppIcon.common.personPlaceholder
                .resizable()
                .scaledToFill()
                .frame(width: Layout.avatarSize, height: Layout.avatarSize)
                .background(AppColor.backgrounds.fill)
                .clipShape(Circle())
                .overlay {
                    Circle()
                        .strokeBorder(
                            AppColor.text.textPrimary.opacity(Layout.avatarRingOpacity),
                            lineWidth: Layout.avatarRingWidth
                        )
                }

            VStack(spacing: Layout.textSpacing) {
                Text(verbatim: item.name)
                    .font(AppFont.footnoteSemibold.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .multilineTextAlignment(.center)
                    .lineLimit(1)
                    .truncationMode(.tail)

                Text(verbatim: item.character)
                    .font(AppFont.caption.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineLimit(1)
                    .truncationMode(.tail)
            }
            .frame(width: Layout.cardWidth)
        }
        .frame(width: Layout.cardWidth)
    }
}

#Preview {
    ContentDetailCastCard(
        item: ContentDetailCastItem(
            id: 0,
            name: "Lena Hartmann",
            character: "Dr. Vogel"
        )
    )
}
