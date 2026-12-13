//
//  ContentDetailSectionHeader.swift
//  Frame
//
//  Created by Metin Yıldız on 13.12.2026.
//

import SwiftUI

struct ContentDetailSectionHeader: View {
    private enum Layout {
        static let titleTrackingEm: CGFloat = -0.01
    }

    let title: LocalizedStringKey

    var body: some View {
        Text(title)
            .font(AppFont.title2.font)
            .tracking(AppFont.title2.tracking(em: Layout.titleTrackingEm))
            .foregroundStyle(AppColor.text.textPrimary)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: Constants.Size.minTapTarget)
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
            .accessibilityAddTraits(.isHeader)
    }
}

#Preview {
    ContentDetailSectionHeader(title: "contentDetail.cast.title")
        .environment(\.locale, Locale(identifier: "tr"))
}
