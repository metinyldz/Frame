//
//  ContentListView.swift
//  Frame
//
//  Created by Metin Yıldız on 7.12.2026.
//

import SwiftUI

private enum Layout {
    static let columnSpacing: CGFloat = Constants.Spacing.md
    static let rowSpacing: CGFloat = Constants.Spacing.lg
    static let posterHeightRatio: CGFloat = 0.58
    static let placeholderRuntime = "2 sa 18 dk"
}

struct ContentListView<Header: View>: View {
    @Environment(NavigationState.self) private var navigationState: NavigationState?

    let title: String?
    let items: [ContentListItem]
    let columnCount: Int
    let cardTextSize: ContentPosterCard.TextSize
    let isScrollable: Bool
    let backgroundColor: Color?
    let onSelect: ((ContentListItem) -> Void)?
    @ViewBuilder let header: () -> Header

    init(
        title: String? = nil,
        items: [ContentListItem],
        columnCount: Int = 2,
        cardTextSize: ContentPosterCard.TextSize = .regular,
        isScrollable: Bool = true,
        backgroundColor: Color? = nil,
        onSelect: ((ContentListItem) -> Void)? = nil,
        @ViewBuilder header: @escaping () -> Header
    ) {
        self.title = title
        self.items = items
        self.columnCount = max(columnCount, 1)
        self.cardTextSize = cardTextSize
        self.isScrollable = isScrollable
        self.backgroundColor = backgroundColor
        self.onSelect = onSelect
        self.header = header
    }

    private var columns: [GridItem] {
        Array(
            repeating: GridItem(.flexible(), spacing: Layout.columnSpacing),
            count: columnCount
        )
    }

    var body: some View {
        content
            .modifier(OptionalNavigationTitleModifier(title: title))
            .modifier(OptionalBackgroundModifier(color: backgroundColor))
    }

    @ViewBuilder
    private var content: some View {
        if isScrollable {
            GeometryReader { geometry in
                ScrollView(showsIndicators: false) {
                    VStack(spacing: .zero) {
                        header()

                        grid
                            .frame(maxWidth: maxGridWidth(for: geometry.size.height))
                            .padding(.top, Constants.Spacing.md)
                            .padding(.horizontal, Constants.Spacing.screenHorizontal)
                            .padding(.bottom, Constants.Spacing.lg)
                            .frame(maxWidth: .infinity)
                    }
                }
                .scrollIfNeeded()
            }
        } else {
            VStack(spacing: .zero) {
                header()

                grid
                    .padding(.top, Constants.Spacing.md)
                    .padding(.horizontal, Constants.Spacing.screenHorizontal)
                    .padding(.bottom, Constants.Spacing.lg)
            }
        }
    }

    private var grid: some View {
        LazyVGrid(columns: columns, spacing: Layout.rowSpacing) {
            ForEach(items) { item in
                Button {
                    handleSelection(for: item)
                } label: {
                    ContentPosterCard(
                        textSize: cardTextSize,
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

    private func maxGridWidth(for containerHeight: CGFloat) -> CGFloat {
        let maxCardWidth = containerHeight * Layout.posterHeightRatio * Constants.Size.posterAspectRatio
        return (maxCardWidth * CGFloat(columnCount)) + (Layout.columnSpacing * CGFloat(columnCount - 1))
    }

    private func handleSelection(for item: ContentListItem) {
        if let onSelect {
            onSelect(item)
        } else {
            navigationState?.navigate(
                to: .contentDetail(title: item.title, items: Layout.placeholderRuntime)
            )
        }
    }
}

extension ContentListView where Header == EmptyView {
    init(
        title: String? = nil,
        items: [ContentListItem],
        columnCount: Int = 2,
        cardTextSize: ContentPosterCard.TextSize = .regular,
        isScrollable: Bool = true,
        backgroundColor: Color? = nil,
        onSelect: ((ContentListItem) -> Void)? = nil
    ) {
        self.init(
            title: title,
            items: items,
            columnCount: columnCount,
            cardTextSize: cardTextSize,
            isScrollable: isScrollable,
            backgroundColor: backgroundColor,
            onSelect: onSelect
        ) {
            EmptyView()
        }
    }
}

private struct OptionalNavigationTitleModifier: ViewModifier {
    let title: String?

    func body(content: Content) -> some View {
        if let title {
            content
                .navigationTitle(LocalizedStringKey(title))
                .navigationBarTitleDisplayMode(.large)
        } else {
            content
        }
    }
}

private struct OptionalBackgroundModifier: ViewModifier {
    let color: Color?

    func body(content: Content) -> some View {
        if let color {
            content.background(color.ignoresSafeArea())
        } else {
            content
        }
    }
}

#Preview("Standalone") {
    NavigationStack {
        ContentListView(
            title: "explore.popularMovies.title",
            items: ExploreViewModel().makeMockContentListItems(),
            backgroundColor: AppColor.backgrounds.surface
        )
    }
    .environment(NavigationState())
    .environment(\.locale, Locale(identifier: "tr"))
}

#Preview("Embedded") {
    ContentListView(
        items: ExploreViewModel().makeMockContentListItems()
    )
    .background(AppColor.backgrounds.background.ignoresSafeArea())
}

#Preview("With Header") {
    ContentListView(
        items: ExploreViewModel().makeMockContentListItems(),
        backgroundColor: AppColor.backgrounds.background
    ) {
        Text(verbatim: "Header")
            .font(AppFont.heading10.font)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, Constants.Spacing.xs)
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }
}
