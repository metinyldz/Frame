//
//  ContentListView.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import SwiftUI

struct ContentListView: View {
    @Environment(NavigationState.self) private var navigationState

    private enum Layout {
        static let columnCount = 2
        static let titleTracking: CGFloat = -0.68
    }

    let title: String
    let items: [ContentListItem]

    private let columns: [GridItem] = Array(
        repeating: GridItem(.flexible(), spacing: Constants.Spacing.md),
        count: Layout.columnCount
    )

    var body: some View {
        ZStack {
            AppColor.backgrounds.surface
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: Constants.Spacing.md) {
                    headerTitle

                    LazyVGrid(columns: columns, spacing: Constants.Spacing.lg) {
                        ForEach(items) { item in
                            Button {
                                navigateToContentDetail(for: item)
                            } label: {
                                ContentPosterCard(
                                    rate: item.rate,
                                    title: item.title,
                                    year: item.year
                                )
                                .contentShape(Rectangle())
                            }
                            .buttonStyle(.plain)
                            .accessibilityHint("home.goToContentDetail.accessibility.hint")
                        }
                    }
                }
                .padding(.top, Constants.Spacing.md)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .padding(.bottom, Constants.Spacing.lg)
            }
        }
    }

    private var headerTitle: some View {
        Text(LocalizedStringKey(title))
            .font(AppFont.largeTitle.font)
            .tracking(Layout.titleTracking)
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(AppColor.text.textPrimary)
            .accessibilityAddTraits(.isHeader)
    }

    private func navigateToContentDetail(for item: ContentListItem) {
        navigationState.navigate(to: .contentDetail)
    }
}

#Preview {
    ContentListView(
        title: "explore.popularMovies.title",
        items: ExploreViewModel().makeMockContentListItems()
    )
    .environment(NavigationState())
    .environment(\.locale, Locale(identifier: "tr"))
}
