//
//  UndecidedRecommendButton.swift
//  Frame
//
//  Created by Metin Yıldız on 28.12.2026.
//

import SwiftUI

struct UndecidedRecommendButton: View {
    let action: () -> Void

    var body: some View {
        PrimaryActionButton(
            title: "undecided.recommend.title",
            icon: AppIcon.icons.sparkles,
            radius: Constants.CornerRadius.card,
            action: action
        )
    }
}

#Preview {
    UndecidedRecommendButton { }
        .padding(Constants.Spacing.screenHorizontal)
        .background(AppColor.backgrounds.background)
        .environment(\.locale, Locale(identifier: "tr"))
}
