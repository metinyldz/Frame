//
//  CastDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI
import UIKit

struct CastDetailView: View {
    @Environment(NavigationState.self) private var navigationState
    @State private var isBiographyExpanded = false

    private enum Layout {
        // Hero
        static let heroHeight: CGFloat = 450
        static let heroPlaceholderIconSize: CGFloat = 136
        static let heroPlaceholderSilhouetteColor = Color(
            light: UIColor(red: 0xC4 / 255.0, green: 0xC8 / 255.0, blue: 0xCF / 255.0, alpha: 1.0),
            dark: UIColor(red: 0x3A / 255.0, green: 0x3D / 255.0, blue: 0x45 / 255.0, alpha: 1.0)
        )
        static let heroBorderOpacity: Double = 0.06
        static let heroGradientTopOpacity: Double = 0
        static let heroGradientTopLocation: CGFloat = 0.55
        static let heroGradientMiddleOpacity: Double = 0.88
        static let heroGradientMiddleLocation: CGFloat = 0.88
        static let heroGradientBottomLocation: CGFloat = 1

        // Layout & Info Card
        static let contentTopOffset: CGFloat = 386
        static let contentBottomPadding: CGFloat = 58
        static let infoCardTopSpacing: CGFloat = 20
        static let infoIconSize: CGFloat = 20
        static let borderWidth: CGFloat = 1

        // Biography
        static let biographyCollapsedLineLimit: Int = 4
        static let biographyLineSpacing: CGFloat = 2
        static let biographyAnimationDuration: Double = 0.2

        // Known For Grid
        static let gridColumnCount: Int = 3
        static let gridRowSpacing: CGFloat = 20

        // Typography & Placeholder
        static let singleLineLimit: Int = 1
        static let placeholderItemCount: Int = 6
        static let placeholderYear = "2026"
        static let placeholderRuntime = "2 sa 18 dk"
    }

    private let gridColumns: [GridItem] = Array(
        repeating: GridItem(.flexible(), spacing: Constants.Spacing.sm),
        count: Layout.gridColumnCount
    )

    var body: some View {
        ScrollView(showsIndicators: false) {
            ZStack(alignment: .top) {
                heroImage

                VStack(spacing: .zero) {
                    header
                        .padding(.top, Layout.contentTopOffset)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)

                    infoCard
                        .padding(.top, Layout.infoCardTopSpacing)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)

                    biography
                        .padding(.top, Constants.Spacing.lg)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)

                    knownForContents
                        .padding(.top, Constants.Spacing.lg)
                        .padding(.horizontal, Constants.Spacing.screenHorizontal)
                }
                .padding(.bottom, Layout.contentBottomPadding)
            }
        }
        .scrollIfNeeded()
        .ignoresSafeArea(edges: .top)
        .background(AppColor.backgrounds.background)
        .navigationTitle("castDetail.title")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var heroImage: some View {
        ZStack {
            AppColor.backgrounds.fill

            // TODO: Add Profile Image
            Image(systemName: "person.fill")
                .resizable()
                .scaledToFit()
                .frame(width: Layout.heroPlaceholderIconSize, height: Layout.heroPlaceholderIconSize)
                .foregroundStyle(Layout.heroPlaceholderSilhouetteColor)
        }
        .frame(maxWidth: .infinity)
        .frame(height: Layout.heroHeight)
        .clipped()
        .overlay {
            Rectangle()
                .strokeBorder(
                    AppColor.text.textPrimary.opacity(Layout.heroBorderOpacity),
                    lineWidth: Layout.borderWidth
                )
        }
        .linearGradientOverlay(
            stops: [
                .init(
                    color: AppColor.backgrounds.background.opacity(Layout.heroGradientTopOpacity),
                    location: Layout.heroGradientTopLocation
                ),
                .init(
                    color: AppColor.backgrounds.background.opacity(Layout.heroGradientMiddleOpacity),
                    location: Layout.heroGradientMiddleLocation
                ),
                .init(
                    color: AppColor.backgrounds.background,
                    location: Layout.heroGradientBottomLocation
                )
            ]
        )
        .accessibilityHidden(true)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(verbatim: "Deniz Arslan")
                .font(AppFont.heading5Heavy.font)
                .tracking(AppFont.heading5Heavy.tracking)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityAddTraits(.isHeader)

            Text("castDetail.department.acting")
                .font(AppFont.heading12.font)
                .foregroundStyle(AppColor.text.textSecondary)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var infoCard: some View {
        VStack(spacing: .zero) {
            infoRow(
                icon: AppIcon.icons.calendar,
                label: "castDetail.birthDate.label",
                value: "14 Mart 1991 (35)"
            )

            Rectangle()
                .fill(AppColor.lines.separator)
                .frame(height: Layout.borderWidth)

            infoRow(
                icon: AppIcon.icons.mappin,
                label: "castDetail.birthPlace.label",
                value: "İzmir, Türkiye"
            )
        }
        .background(
            AppColor.backgrounds.surface,
            in: RoundedRectangle(cornerRadius: Constants.CornerRadius.card)
        )
        .overlay(
            RoundedRectangle(cornerRadius: Constants.CornerRadius.card)
                .strokeBorder(AppColor.lines.separator, lineWidth: Layout.borderWidth)
        )
    }

    private func infoRow(icon: Image, label: LocalizedStringKey, value: String) -> some View {
        HStack(alignment: .center, spacing: Constants.Spacing.sm) {
            icon
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.infoIconSize, height: Layout.infoIconSize)
                .foregroundStyle(AppColor.text.textSecondary)
                .accessibilityHidden(true)

            Text(label)
                .font(AppFont.link.font)
                .foregroundStyle(AppColor.text.textSecondary)

            Spacer(minLength: Constants.Spacing.sm)

            Text(verbatim: value)
                .font(AppFont.linkMedium.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .multilineTextAlignment(.trailing)
                .lineLimit(Layout.singleLineLimit)
        }
        .padding(.horizontal, Constants.Spacing.md)
        .frame(height: Constants.Size.minTapTarget)
    }

    private var biography: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            Text("castDetail.biography.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .lineLimit(Layout.singleLineLimit)
                .font(AppFont.heading10.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .accessibilityAddTraits(.isHeader)

            Text(verbatim: "Deniz Arslan İzmir'de doğdu, tiyatro eğitimini Ankara'da tamamladı. Sahnede başlayan kariyerini kısa filmlerle sürdürdü ve Kum Saati'ndeki Mira rolüyle geniş kitlelere ulaştı. Bağımsız sinema ve bilim kurgu yapımlarındaki performanslarıyla birçok ulusal festivalde ödül kazandı.")
                .font(AppFont.heading12Long.font)
                .lineSpacing(Layout.biographyLineSpacing)
                .foregroundStyle(AppColor.text.textPrimary)
                .multilineTextAlignment(.leading)
                .lineLimit(isBiographyExpanded ? nil : Layout.biographyCollapsedLineLimit)
                .frame(maxWidth: .infinity, alignment: .leading)

            Button {
                withAnimation(.easeInOut(duration: Layout.biographyAnimationDuration)) {
                    isBiographyExpanded.toggle()
                }
            } label: {
                Text(isBiographyExpanded ? "contentDetail.readLess.title" : "contentDetail.readMore.title")
                    .font(AppFont.linkSemibold.font)
                    .foregroundStyle(AppColor.accent.accent)
                    .frame(height: Constants.Size.minTapTarget, alignment: .center)
            }
            .buttonStyle(.plain)
        }
    }

    private var knownForContents: some View {
        VStack(spacing: .zero) {
            Text("castDetail.knownFor.title")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(AppFont.heading9.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .padding(.bottom, Constants.Spacing.md)
                .accessibilityAddTraits(.isHeader)

            LazyVGrid(columns: gridColumns, spacing: Layout.gridRowSpacing) {
                ForEach(0..<Layout.placeholderItemCount, id: \.self) { _ in
                    Button {
                        navigateToContentDetail()
                    } label: {
                        ContentPosterCard(
                            textSize: .compact,
                            rate: "8,0",
                            title: "Kum Saati",
                            year: Layout.placeholderYear
                        )
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityHint("home.goToContentDetail.accessibility.hint")
                }
            }
        }
    }

    private func navigateToContentDetail() {
        navigationState.navigate(
            to: .contentDetail(
                title: Layout.placeholderYear,
                items: Layout.placeholderRuntime
            )
        )
    }
}

#Preview {
    CastDetailView()
        .environment(NavigationState())
        .environment(\.locale, Locale(identifier: "tr"))
}
