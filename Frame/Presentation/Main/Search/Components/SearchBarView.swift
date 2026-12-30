//
//  SearchBarView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI
import UIKit

struct SearchBarView: View {
    private enum Layout {
        static let clearIconColor = Color(
            light: UIColor(red: 0xA4 / 255.0, green: 0xA8 / 255.0, blue: 0xB0 / 255.0, alpha: 1.0),
            dark: UIColor(red: 0x5E / 255.0, green: 0x62 / 255.0, blue: 0x6B / 255.0, alpha: 1.0)
        )
    }

    @Binding var searchText: String

    var body: some View {
        TextField(text: $searchText) { Text(verbatim: "Arama Yap") }
            .font(AppFont.heading12.font)
            .frame(height: 36)
            .frame(maxWidth: .infinity)
            .padding(.horizontal, 36)
            .background(
                AppColor.backgrounds.fill,
                in: RoundedRectangle(cornerRadius: 10)
            )
            .overlay(alignment: .leading) {
                AppIcon.mainTab.tabIcons.magnifyingglass
                    .resizable()
                    .renderingMode(.template)
                    .frame(width: 18, height: 18)
                    .aspectRatio(contentMode: .fit)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .padding(.horizontal, 12)
            }
            .overlay(alignment: .trailing) {
                if searchText.count > 0 {
                    Button {
                        //TODO: Add clear textfield action
                        searchText = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .resizable()
                            .renderingMode(.template)
                            .frame(width: 14, height: 14)
                            .aspectRatio(contentMode: .fit)
                            .foregroundStyle(Layout.clearIconColor)
                            .padding(.horizontal, 12)
                    }
                }
            }
    }
}

#Preview {
    SearchBarView(searchText: .constant("Son Fener"))
        .padding(Constants.Spacing.screenHorizontal)
        .background(AppColor.backgrounds.background)
}
