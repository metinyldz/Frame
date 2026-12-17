//
//  CastDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct CastDetailView: View {
    @Environment(NavigationState.self) private var navigationState
    @Environment(\.locale) private var locale
    @State private var viewModel: CastDetailViewModel

    private enum Layout {
        static let contentTopOffset: CGFloat = 386
        static let contentBottomPadding: CGFloat = 58
        static let infoCardTopSpacing: CGFloat = 20
        static let biographyCollapsedLineLimit: Int = 4
        static let biographyLineSpacing: CGFloat = 2
        static let biographyAnimationDuration: Double = 0.2
        static let gridColumnCount: Int = 3
        static let gridRowSpacing: CGFloat = 20
        static let actingDepartmentKey = "Acting"
        static let placeholderRuntime = "2 sa 18 dk"
        static let sectionHeaderTrackingEm: CGFloat = -0.01
    }

    private let gridColumns: [GridItem] = Array(
        repeating: GridItem(.flexible(), spacing: Constants.Spacing.sm),
        count: Layout.gridColumnCount
    )

    init(personId: Int = 0, personName: String? = nil) {
        _viewModel = State(
            initialValue: CastDetailViewModel(personId: personId, personName: personName)
        )
    }

    var body: some View {
        ZStack(alignment: .top) {
            AppColor.backgrounds.background
                .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                ZStack(alignment: .top) {
                    CastDetailHeroView(profileImageURL: viewModel.person.profileImageURL)

                    VStack(alignment: .leading, spacing: .zero) {
                        nameSection
                            .padding(.top, Layout.contentTopOffset)

                        infoCardSection

                        if !viewModel.person.resolvedBiography.isEmpty {
                            biographySection
                                .padding(.top, Constants.Spacing.lg)
                        }

                        if !viewModel.person.knownForItems.isEmpty {
                            knownForSection
                                .padding(.top, Constants.Spacing.md)
                        }
                    }
                    .padding(.bottom, Layout.contentBottomPadding)
                }
            }
            .ignoresSafeArea(edges: .top)
        }
    }

    private var nameSection: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(verbatim: viewModel.person.name)
                .font(AppFont.heading5Heavy.font)
                .tracking(AppFont.heading5Heavy.tracking)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityAddTraits(.isHeader)

            departmentView
        }
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    @ViewBuilder
    private var departmentView: some View {
        if let department = viewModel.person.knownForDepartment,
           !department.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            Group {
                if department == Layout.actingDepartmentKey {
                    Text("castDetail.department.acting")
                } else {
                    Text(verbatim: department)
                }
            }
            .font(AppFont.heading12.font)
            .foregroundStyle(AppColor.text.textSecondary)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    @ViewBuilder
    private var infoCardSection: some View {
        let birthDateText = viewModel.person.formattedBirthDateWithAge(locale: locale)
        let birthPlaceText = viewModel.person.placeOfBirth
        let hasBirthDate = birthDateText?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
        let hasBirthPlace = birthPlaceText?.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false

        if hasBirthDate || hasBirthPlace {
            CastDetailInfoCard(
                birthDateText: birthDateText,
                birthPlaceText: birthPlaceText
            )
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
            .padding(.top, Layout.infoCardTopSpacing)
        }
    }

    private var biographySection: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text("castDetail.biography.title")
                .font(AppFont.heading10.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityAddTraits(.isHeader)

            Text(verbatim: viewModel.person.resolvedBiography)
                .font(AppFont.heading12Long.font)
                .lineSpacing(Layout.biographyLineSpacing)
                .foregroundStyle(AppColor.text.textPrimary)
                .multilineTextAlignment(.leading)
                .lineLimit(viewModel.isBiographyExpanded ? nil : Layout.biographyCollapsedLineLimit)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.top, Constants.Spacing.xs)

            Button {
                withAnimation(.easeInOut(duration: Layout.biographyAnimationDuration)) {
                    viewModel.toggleBiography()
                }
            } label: {
                Text(viewModel.isBiographyExpanded ? "contentDetail.readLess.title" : "contentDetail.readMore.title")
                    .font(AppFont.linkSemibold.font)
                    .foregroundStyle(AppColor.accent.accentInk)
                    .frame(height: Constants.Size.minTapTarget, alignment: .center)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    private var knownForSection: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            Text("castDetail.knownFor.title")
                .font(AppFont.heading9.font)
                .tracking(AppFont.heading9.tracking(em: Layout.sectionHeaderTrackingEm))
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .frame(height: Constants.Size.minTapTarget)
                .padding(.horizontal, Constants.Spacing.screenHorizontal)
                .accessibilityAddTraits(.isHeader)

            LazyVGrid(columns: gridColumns, spacing: Layout.gridRowSpacing) {
                ForEach(viewModel.person.knownForItems) { item in
                    Button {
                        navigationState.navigate(
                            to: .contentDetail(
                                title: item.year,
                                items: Layout.placeholderRuntime
                            )
                        )
                    } label: {
                        ContentPosterCard(
                            textSize: .compact,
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
            .padding(.horizontal, Constants.Spacing.screenHorizontal)
        }
    }
}

#Preview {
    CastDetailView()
        .environment(NavigationState())
        .environment(\.locale, Locale(identifier: "tr"))
}
