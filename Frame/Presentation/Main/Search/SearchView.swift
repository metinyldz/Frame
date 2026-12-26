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
        static let ratingStarSize: CGFloat = 14
        static let ratingTopSpacing: CGFloat = 2
        static let chevronSize: CGFloat = 12
        static let singleLineLimit: Int = 1
        static let placeholderRuntime = "2 sa 18 dk"
    }
    
    var body: some View {
        VStack(spacing: Constants.Spacing.xs) {
            searchTextfield
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
            
            picker
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
            
            searchResult
        }
        .background(
            AppColor.backgrounds.background
                .ignoresSafeArea()
        )
    }
    
    private var searchTextfield: some View {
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
                            .foregroundStyle(AppColor.text.textSecondary)
                            .padding(.horizontal, 12)
                    }
                }
            }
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
    
    private var searchResult: some View {
        let results = viewModel.makeMockSearchResults()
        return List {
            Section {
                ForEach(results) { item in
                    Button {
                        navigateToContentDetail(for: item)
                    } label: {
                        searchResultRow(item)
                            .contentShape(Rectangle())
                    }
                    .listRowBackground(AppColor.backgrounds.surface)
                }
            } header: {
                Text(verbatim: "\(results.count) sonuç")
                    .font(AppFont.caption.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .textCase(nil)
            }
        }
        .listStyle(.insetGrouped)
        .scrollContentBackground(.hidden)
    }

    private func searchResultRow(_ item: SearchResultItem) -> some View {
        HStack(spacing: Constants.Spacing.md) {
            searchResultThumbnail(for: item.type)

            VStack(alignment: .leading, spacing: Constants.Spacing.xxs) {
                Text(verbatim: item.title)
                    .font(AppFont.heading12Semibold.font)
                    .foregroundStyle(AppColor.text.textPrimary)
                    .lineLimit(Layout.singleLineLimit)

                Text(verbatim: item.subtitle)
                    .font(AppFont.link.font)
                    .foregroundStyle(AppColor.text.textSecondary)
                    .lineLimit(Layout.singleLineLimit)

                if let rate = item.rate, !rate.isEmpty {
                    HStack(spacing: Constants.Spacing.xxs) {
                        AppIcon.icons.starFill
                            .renderingMode(.template)
                            .resizable()
                            .scaledToFit()
                            .frame(width: Layout.ratingStarSize, height: Layout.ratingStarSize)
                            .foregroundStyle(AppColor.accent.accent)
                            .accessibilityHidden(true)

                        Text(verbatim: rate)
                            .font(AppFont.linkBold.font)
                            .monospacedDigit()
                            .foregroundStyle(AppColor.text.textPrimary)
                    }
                    .padding(.top, Layout.ratingTopSpacing)
                }
            }
            .alignmentGuide(.listRowSeparatorLeading) { dimensions in
                dimensions[.leading]
            }

            Spacer(minLength: Constants.Spacing.xs)

            AppIcon.icons.chevronRight
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.chevronSize, height: Layout.chevronSize)
                .foregroundStyle(AppColor.text.textSecondary)
                .accessibilityHidden(true)
        }
        .padding(.vertical, Constants.Spacing.xxs)
    }

    @ViewBuilder
    private func searchResultThumbnail(for type: SearchResultType) -> some View {
        switch type {
        case .movie, .tv:
            AppIcon.common.posterPlaceholderFilmCard
                .resizable()
                .scaledToFill()
                .frame(
                    width: Constants.Size.thumbnailWidth,
                    height: Constants.Size.thumbnailHeight
                )
                .background(AppColor.backgrounds.fill)
                .roundedCorners(Constants.CornerRadius.poster)
                .accessibilityHidden(true)
        case .person:
            AppIcon.common.personPlaceholder
                .resizable()
                .scaledToFill()
                .frame(
                    width: Constants.Size.thumbnailWidth,
                    height: Constants.Size.thumbnailWidth
                )
                .clipShape(Circle())
                .accessibilityHidden(true)
        }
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
