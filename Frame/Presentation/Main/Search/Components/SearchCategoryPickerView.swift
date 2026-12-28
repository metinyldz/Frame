//
//  SearchCategoryPickerView.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct SearchCategoryPickerView: View {
    @Binding var selectedCategory: String
    let categories: [String]

    var body: some View {
        Picker(selection: $selectedCategory) {
            ForEach(categories, id: \.self) { category in
                Text(verbatim: category).tag(category)
            }
        } label: {
            Text(verbatim: "Kategori")
        }
        .pickerStyle(.segmented)
    }
}

#Preview {
    SearchCategoryPickerView(
        selectedCategory: .constant("Tümü"),
        categories: ["Tümü", "Filmler", "Diziler", "Oyuncular"]
    )
    .padding(Constants.Spacing.screenHorizontal)
    .background(AppColor.backgrounds.background)
}
