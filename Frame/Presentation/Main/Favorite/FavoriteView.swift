//
//  FavoriteView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct FavoriteView: View {
    @StateObject private var viewModel = FavoriteViewModel()
    @State private var selectedCategory = "Tümü"
    let categories = ["Tümü", "Filmler", "Diziler", "Oyuncular"]

    var body: some View {
        ContentListView(
            items: viewModel.makeMockFavoriteItems(),
            backgroundColor: AppColor.backgrounds.background
        ) {
            picker
                .padding(.top, Constants.Spacing.xs)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
        }
        .navigationTitle("favorites.title")
        .navigationBarTitleDisplayMode(.large)
    }

    private var picker: some View {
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
    NavigationStack {
        FavoriteView()
    }
}
