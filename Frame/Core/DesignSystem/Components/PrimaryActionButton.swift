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
    
    var body: some View {
        Button {
            print("Clicked!")
        } label: {
            Text(title)
                .font(.system(size: 17))
                .fontWeight(.semibold)
                .foregroundStyle(AppColor.text.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: Constants.Size.buttonHeight)
                .background(AppColor.accent.accent)
                .roundedCorners(radius)
                .padding(.horizontal, Constants.Spacing.lg)
        }
    }
}

#Preview {
    PrimaryActionButton(title: "Devam Et", radius: Constants.CornerRadius.card)
}
