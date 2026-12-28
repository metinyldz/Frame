//
//  UndecidedHeadlineView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct UndecidedHeadlineView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text("undecided.headline.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading5Heavy.font)
                .foregroundStyle(AppColor.text.textPrimary)

            Text("undecided.headline.subtitle")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading12.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .lineLimit(2)
                .padding(.top, Constants.Spacing.xs)
        }
    }
}

#Preview {
    UndecidedHeadlineView()
        .padding(Constants.Spacing.screenHorizontal)
        .background(AppColor.backgrounds.background)
        .environment(\.locale, Locale(identifier: "tr"))
}
