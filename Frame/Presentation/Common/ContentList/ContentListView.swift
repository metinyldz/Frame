//
//  ContentListView.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import SwiftUI

struct ContentListView: View {
    @Environment(NavigationState.self) private var navigationState
    @State private var containerSize: CGSize = .zero

    private enum Layout {
        static let minColumnCount = 2
        static let maxPosterHeight: CGFloat = 240
        static let posterHeightRatio: CGFloat = 0.58
        static let titleTrackingEm: CGFloat = -0.02
    }

    private struct GridMetrics {
        let columns: [GridItem]
        let textSize: ContentPosterCard.TextSize
    }

    let title: String
    let items: [ContentListItem]

    var body: some View {
        let metrics = gridMetrics(for: containerSize)

        ZStack {
            AppColor.backgrounds.surface
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: Constants.Spacing.md) {
                    headerTitle

                    LazyVGrid(columns: metrics.columns, spacing: Constants.Spacing.lg) {
                        ForEach(items) { item in
                            Button {
                                navigateToContentDetail(for: item)
                            } label: {
                                ContentPosterCard(
                                    textSize: metrics.textSize,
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
            .onGeometryChange(for: CGSize.self) { proxy in
                proxy.size
            } action: { newSize in
                containerSize = newSize
            }
        }
    }

    private func gridMetrics(for containerSize: CGSize) -> GridMetrics {
        let totalHorizontalPadding = Constants.Spacing.screenHorizontal + Constants.Spacing.screenHorizontal
        let availableWidth = max(containerSize.width - totalHorizontalPadding, .zero)
        let allowedPosterHeight = min(
            containerSize.height * Layout.posterHeightRatio,
            Layout.maxPosterHeight
        )
        let maxPosterWidth = allowedPosterHeight * Constants.Size.posterAspectRatio
        let columnSpacing = Constants.Spacing.sm

        let columnCount: Int
        if maxPosterWidth > .zero {
            let calculatedCount = Int(
                ceil((availableWidth + columnSpacing) / (maxPosterWidth + columnSpacing))
            )
            columnCount = max(Layout.minColumnCount, calculatedCount)
        } else {
            columnCount = Layout.minColumnCount
        }

        let totalSpacing = columnSpacing * CGFloat(columnCount - 1)
        let cardWidth = max((availableWidth - totalSpacing) / CGFloat(columnCount), .zero)
        let textSize: ContentPosterCard.TextSize =
            (cardWidth > .zero && cardWidth < Constants.Size.posterWidth) ? .compact : .regular

        let columns = Array(
            repeating: GridItem(.flexible(), spacing: columnSpacing),
            count: columnCount
        )
        return GridMetrics(columns: columns, textSize: textSize)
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
