//
//  UndecidedContentTypeSectionView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct UndecidedContentTypeSectionView: View {
    @Binding var selectedContentType: UndecidedContentType

    var body: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text("undecided.contentType.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.caption.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .lineLimit(1)

            Picker(selection: $selectedContentType) {
                ForEach(UndecidedContentType.allCases) { type in
                    Text(type.title).tag(type)
                }
            } label: {
                Text("undecided.contentType.title")
            }
            .pickerStyle(.segmented)
            .padding(.top, Constants.Spacing.xs)
        }
    }
}

#Preview {
    UndecidedContentTypeSectionView(selectedContentType: .constant(.movie))
        .padding(Constants.Spacing.screenHorizontal)
        .background(AppColor.backgrounds.background)
        .environment(\.locale, Locale(identifier: "tr"))
}
