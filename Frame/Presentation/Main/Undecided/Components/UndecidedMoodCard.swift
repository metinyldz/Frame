//
//  UndecidedMoodCard.swift
//  Frame
//
//  Created by Metin Yıldız on 27.12.2026.
//

import SwiftUI
import UIKit

struct UndecidedMoodCard: View {
    private enum Layout {
        static let cornerRadius: CGFloat = Constants.CornerRadius.hero
        static let iconCircleSize: CGFloat = 44
        static let iconSize: CGFloat = 20
        static let unselectedBorderWidth: CGFloat = 1
        static let selectedBorderWidth: CGFloat = 2
        static let checkmarkBadgeSize: CGFloat = 22
        static let checkmarkIconSize: CGFloat = 11
        static let selectedIconBackgroundColor = Color(
            light: UIColor(red: 0xFF / 255.0, green: 0xE7 / 255.0, blue: 0xE0 / 255.0, alpha: 1.0),
            dark: UIColor(red: 0x3A / 255.0, green: 0x22 / 255.0, blue: 0x1C / 255.0, alpha: 1.0)
        )
    }

    let mood: UndecidedMood
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: Constants.Spacing.sm) {
                ZStack {
                    Circle()
                        .fill(
                            isSelected
                                ? Layout.selectedIconBackgroundColor
                                : AppColor.backgrounds.fill
                        )
                        .frame(width: Layout.iconCircleSize, height: Layout.iconCircleSize)

                    mood.icon
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: Layout.iconSize, height: Layout.iconSize)
                        .foregroundStyle(isSelected ? AppColor.accent.accent : AppColor.text.textPrimary)
                }
                .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: Constants.Spacing.xxs) {
                    Text(mood.title)
                        .font(AppFont.heading10.font)
                        .foregroundStyle(AppColor.text.textPrimary)
                        .lineLimit(1)

                    Text(mood.subtitle)
                        .font(AppFont.caption.font)
                        .foregroundStyle(AppColor.text.textSecondary)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Constants.Spacing.md)
            .background(
                AppColor.backgrounds.surface,
                in: RoundedRectangle(cornerRadius: Layout.cornerRadius, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: Layout.cornerRadius, style: .continuous)
                    .strokeBorder(
                        isSelected ? AppColor.accent.accent : AppColor.lines.separator,
                        lineWidth: isSelected ? Layout.selectedBorderWidth : Layout.unselectedBorderWidth
                    )
            }
            .overlay(alignment: .topTrailing) {
                if isSelected {
                    ZStack {
                        Circle()
                            .fill(AppColor.accent.accent)
                            .frame(width: Layout.checkmarkBadgeSize, height: Layout.checkmarkBadgeSize)

                        AppIcon.icons.checkmark
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                            .frame(width: Layout.checkmarkIconSize, height: Layout.checkmarkIconSize)
                            .foregroundStyle(AppColor.accent.onAccent)
                    }
                    .padding(Constants.Spacing.md)
                    .accessibilityHidden(true)
                }
            }
            .contentShape(RoundedRectangle(cornerRadius: Layout.cornerRadius, style: .continuous))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    UndecidedMoodCard(mood: .mystery, isSelected: true) {}
        .padding(Constants.Spacing.screenHorizontal)
        .background(AppColor.backgrounds.background)
        .environment(\.locale, Locale(identifier: "tr"))
}
