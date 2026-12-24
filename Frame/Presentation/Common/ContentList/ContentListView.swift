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
        static let columnSpacing: CGFloat = Constants.Spacing.md
        static let posterHeightRatio: CGFloat = 0.58
        static let titleTrackingEm: CGFloat = -0.02
    }

    private let columns: [GridItem] = Array(
        repeating: GridItem(.flexible(), spacing: Layout.columnSpacing),
        count: Layout.columnCount
    )

    let title: String
    let items: [ContentListItem]

    var body: some View {
        GeometryReader { geometry in
            ScrollView(showsIndicators: false) {
                VStack(spacing: Constants.Spacing.md) {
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
                .frame(maxWidth: maxGridWidth(for: geometry.size.height))
                .padding(.top, Constants.Spacing.md)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .padding(.bottom, Constants.Spacing.lg)
                .frame(maxWidth: .infinity)
            }
            .navigationTitle(LocalizedStringKey(title))
            .navigationBarTitleDisplayMode(.large)
        }
        .background(
            AppColor.backgrounds.surface
                .ignoresSafeArea()
        )
    }

    private func maxGridWidth(for containerHeight: CGFloat) -> CGFloat {
        let maxCardWidth = containerHeight * Layout.posterHeightRatio * Constants.Size.posterAspectRatio
        return (maxCardWidth * CGFloat(Layout.columnCount)) + Layout.columnSpacing
    }

    private var headerTitle: some View {
        Text(LocalizedStringKey(title))
            .font(AppFont.heading5.font)
            .tracking(AppFont.heading5.tracking(em: Layout.titleTrackingEm))
            .frame(maxWidth: .infinity, alignment: .leading)
            .foregroundStyle(AppColor.text.textPrimary)
            .accessibilityAddTraits(.isHeader)
    }

    private func navigateToContentDetail(for item: ContentListItem) {
        navigationState.navigate(to: .contentDetail(title: "2026", items: "2 sa 18 dk"))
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
