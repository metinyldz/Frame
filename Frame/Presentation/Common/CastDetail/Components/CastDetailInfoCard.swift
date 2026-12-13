//
//  CastDetailInfoCard.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import SwiftUI

struct CastDetailInfoCard: View {
    private enum Layout {
        static let iconSize: CGFloat = 20
        static let borderWidth: CGFloat = 1
    }

    private struct RowItem: Identifiable {
        let id: String
        let icon: Image
        let label: LocalizedStringKey
        let value: String
    }

    let birthDateText: String?
    let birthPlaceText: String?

    private var rows: [RowItem] {
        var result: [RowItem] = []

        if let birthDateText, !birthDateText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            result.append(
                RowItem(
                    id: "birthDate",
                    icon: AppIcon.icons.calendar,
                    label: "castDetail.birthDate.label",
                    value: birthDateText
                )
            )
        }

        if let birthPlaceText, !birthPlaceText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            result.append(
                RowItem(
                    id: "birthPlace",
                    icon: AppIcon.icons.mappin,
                    label: "castDetail.birthPlace.label",
                    value: birthPlaceText
                )
            )
        }

        return result
    }

    var body: some View {
        if !rows.isEmpty {
            VStack(spacing: .zero) {
                ForEach(Array(rows.enumerated()), id: \.element.id) { index, row in
                    HStack(alignment: .center, spacing: Constants.Spacing.sm) {
                        row.icon
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                            .frame(width: Layout.iconSize, height: Layout.iconSize)
                            .foregroundStyle(AppColor.text.textSecondary)
                            .accessibilityHidden(true)

                        Text(row.label)
                            .font(AppFont.subheadline.font)
                            .foregroundStyle(AppColor.text.textSecondary)

                        Spacer(minLength: Constants.Spacing.sm)

                        Text(verbatim: row.value)
                            .font(AppFont.subheadlineMedium.font)
                            .foregroundStyle(AppColor.text.textPrimary)
                            .multilineTextAlignment(.trailing)
                            .lineLimit(1)
                    }
                    .padding(.horizontal, Constants.Spacing.md)
                    .frame(height: Constants.Size.minTapTarget)

                    if index < rows.count - 1 {
                        Rectangle()
                            .fill(AppColor.lines.separator)
                            .frame(height: Layout.borderWidth)
                    }
                }
            }
            .background(
                AppColor.backgrounds.surface,
                in: RoundedRectangle(cornerRadius: Constants.CornerRadius.card, style: .continuous)
            )
            .overlay {
                RoundedRectangle(cornerRadius: Constants.CornerRadius.card, style: .continuous)
                    .strokeBorder(AppColor.lines.separator, lineWidth: Layout.borderWidth)
            }
        }
    }
}

#Preview {
    CastDetailInfoCard(
        birthDateText: "14 Mart 1991 (35)",
        birthPlaceText: "İzmir, Türkiye"
    )
    .padding()
    .background(AppColor.backgrounds.background)
    .environment(\.locale, Locale(identifier: "tr"))
}
