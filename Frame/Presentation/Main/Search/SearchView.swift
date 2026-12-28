//
//  SearchView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct SearchView: View {
    @Environment(NavigationState.self) private var navigationState
    @StateObject private var viewModel = SearchViewModel()
    @State private var searchText = ""
    @State private var selectedCategory = "Tümü"
    let categories = ["Tümü", "Filmler", "Diziler", "Oyuncular"]

    private enum Layout {
        static let placeholderRuntime = "2 sa 18 dk"
    }

    var body: some View {
        VStack(spacing: Constants.Spacing.xs) {
            SearchBarView(searchText: $searchText)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)

            SearchCategoryPickerView(
                selectedCategory: $selectedCategory,
                categories: categories
            )
            .padding(.horizontal, Constants.Spacing.screenHorizontal)

            SearchResultListView(
                results: viewModel.makeMockSearchResults(),
                onSelectItem: navigateToContentDetail
            )
        }
        .background(
            AppColor.backgrounds.background
                .ignoresSafeArea()
        )
    }

    private func navigateToContentDetail(for item: SearchResultItem) {
        navigationState.navigate(
            tab: .search,
            to: .contentDetail(
                title: item.title,
                items: Layout.placeholderRuntime
            )
        )
    }
}

#Preview {
    SearchView()
        .environment(NavigationState())
}
