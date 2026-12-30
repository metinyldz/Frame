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
        static let borderWidth: CGFloat = 1
    }

    enum Style {
        case primary
        case secondary

        var backgroundColor: Color {
            switch self {
            case .primary: AppColor.accent.accent
            case .secondary: AppColor.backgrounds.surface
            }
        }

        var borderColor: Color? {
            switch self {
            case .primary: nil
            case .secondary: AppColor.lines.separator
            }
        }

        var foregroundColor: Color {
            switch self {
            case .primary: AppColor.accent.onAccent
            case .secondary: AppColor.text.textPrimary
            }
        }
    }

    var title: String
    var icon: Image? = nil
    var radius: CGFloat = Constants.CornerRadius.card
    var style: Style = .primary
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
            .foregroundStyle(style.foregroundColor)
            .frame(maxWidth: .infinity)
            .frame(height: Constants.Size.buttonHeight)
            .background(style.backgroundColor)
            .roundedCorners(radius)
            .overlay {
                if let borderColor = style.borderColor {
                    RoundedRectangle(cornerRadius: radius, style: .continuous)
                        .strokeBorder(borderColor, lineWidth: Layout.borderWidth)
                }
            }
        }
    }
}

#Preview {
    PrimaryActionButton(
        title: "undecided.recommend.title",
        icon: AppIcon.icons.sparkles,
        radius: Constants.CornerRadius.card
    ) { }
    .padding()
    .environment(\.locale, Locale(identifier: "tr"))
}
