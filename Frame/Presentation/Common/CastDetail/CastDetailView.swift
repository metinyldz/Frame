//
//  CastDetailView.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

struct CastDetailView: View {
    @Environment(NavigationState.self) private var navigationState
    @Environment(\.dismiss) private var dismiss
    @Environment(\.locale) private var locale
    @State private var viewModel: CastDetailViewModel

    private enum Layout {
        static let contentTopOffset: CGFloat = 386
        static let contentBottomPadding: CGFloat = 58
        static let backButtonTopOffset: CGFloat = 4
        static let backButtonBackgroundOpacity: Double = 0.92
        static let backButtonIconSize: CGFloat = 20
        static let infoCardTopSpacing: CGFloat = 20
        static let biographyCollapsedLineLimit: Int = 4
        static let biographyLineSpacing: CGFloat = 2
        static let biographyAnimationDuration: Double = 0.2
        static let gridColumnCount: Int = 3
        static let gridRowSpacing: CGFloat = 20
        static let actingDepartmentKey = "Acting"
        static let placeholderRuntime = "2 sa 18 dk"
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
        ZStack(alignment: .topLeading) {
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

            backButton
                .padding(.top, Layout.backButtonTopOffset)
                .padding(.leading, Constants.Spacing.screenHorizontal)
        }
        .toolbar(.hidden, for: .navigationBar)
    }

    private var backButton: some View {
        Button(action: handleBackTap) {
            AppIcon.icons.chevronLeft
                .renderingMode(.template)
                .resizable()
                .scaledToFit()
                .frame(width: Layout.backButtonIconSize, height: Layout.backButtonIconSize)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(width: Constants.Size.iconButton, height: Constants.Size.iconButton)
                .background(
                    AppColor.backgrounds.surface.opacity(Layout.backButtonBackgroundOpacity),
                    in: Circle()
                )
                .floatingButtonShadow()
        }
        .buttonStyle(.plain)
        .accessibilityLabel("contentDetail.back.accessibility.label")
    }

    private var nameSection: some View {
        VStack(alignment: .leading, spacing: .zero) {
            Text(verbatim: viewModel.person.name)
                .font(AppFont.largeTitleHeavy.font)
                .tracking(AppFont.largeTitleHeavy.tracking)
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
            .font(AppFont.body.font)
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
                .font(AppFont.title3.font)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityAddTraits(.isHeader)

            Text(verbatim: viewModel.person.resolvedBiography)
                .font(AppFont.bodyLong.font)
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
                    .font(AppFont.subheadlineSemibold.font)
                    .foregroundStyle(AppColor.accent.accentInk)
                    .frame(height: Constants.Size.minTapTarget, alignment: .center)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, Constants.Spacing.screenHorizontal)
    }

    private var knownForSection: some View {
        VStack(alignment: .leading, spacing: Constants.Spacing.xs) {
            ContentDetailSectionHeader(title: "castDetail.knownFor.title")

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

    private func handleBackTap() {
        if navigationState.isTabBarHidden {
            navigationState.pop(tab: navigationState.selectedTab)
        } else {
            dismiss()
        }
    }
}

#Preview {
    CastDetailView()
        .environment(NavigationState())
        .environment(\.locale, Locale(identifier: "tr"))
}
