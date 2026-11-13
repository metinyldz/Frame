//
//  PrimaryActionButton.swift
//  Frame
//
//  Created by Metin Yıldız on 12.11.2026.
//

import SwiftUI

struct PrimaryActionButton: View {
    var title: String
    var radius: CGFloat
    var action: () -> Void

    var body: some View {
        Button {
            action()
        } label: {
            Text(LocalizedStringKey(title))
                .font(.system(size: 17))
                .fontWeight(.semibold)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Constants.Size.buttonHeight)
                .background(AppColor.accent.accent)
                .roundedCorners(radius)
        }
    }
}

#Preview {
    PrimaryActionButton(title: "continue", radius: Constants.CornerRadius.card) { }
}
