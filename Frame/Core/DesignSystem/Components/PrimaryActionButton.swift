//
//  PrimaryActionButton.swift
//  Frame
//
//  Created by Metin Yıldız on 12.11.2026.
//

import SwiftUI

struct PrimaryActionButton: View {
    private enum Layout {
        static let iconSize: CGFloat = 18
    }

    var title: String
    var icon: Image? = nil
    var radius: CGFloat = Constants.CornerRadius.card
    var action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            HStack(spacing: Constants.Spacing.xs) {
                if let icon {
                    icon
                        .renderingMode(.template)
                        .resizable()
                        .scaledToFit()
                        .frame(width: Layout.iconSize, height: Layout.iconSize)
                        .accessibilityHidden(true)
                }

                Text(LocalizedStringKey(title))
                    .font(AppFont.heading12Semibold.font)
            }
            .foregroundStyle(AppColor.text.textPrimary)
            .frame(maxWidth: .infinity)
            .frame(height: Constants.Size.buttonHeight)
            .background(AppColor.accent.accent)
            .roundedCorners(radius)
        }
    }
}

#Preview {
    VStack(spacing: Constants.Spacing.md) {
        PrimaryActionButton(title: "continue", radius: Constants.CornerRadius.card) { }
        PrimaryActionButton(
            title: "undecided.recommend.title",
            icon: AppIcon.icons.sparkles,
            radius: Constants.CornerRadius.card
        ) { }
    }
    .padding()
    .environment(\.locale, Locale(identifier: "tr"))
}
