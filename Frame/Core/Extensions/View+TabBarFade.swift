//
//  View+TabBarFade.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

extension View {
    func tabBarFade(isHidden: Bool, duration: TimeInterval = 0.25) -> some View {
        self.onChange(of: isHidden, initial: true) { _, hidden in
            guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                  let window = windowScene.windows.first(where: \.isKeyWindow) ?? windowScene.windows.first else {
                return
            }

            let tabBars = window.allTabBarViews()
            guard !tabBars.isEmpty else { return }

            for tabBar in tabBars {
                tabBar.isUserInteractionEnabled = !hidden
            }

            UIView.animate(
                withDuration: duration,
                delay: 0,
                options: [.curveEaseInOut, .beginFromCurrentState]
            ) {
                for tabBar in tabBars {
                    tabBar.alpha = hidden ? 0 : 1
                }
            }
        }
    }
}

private extension UIView {
    var isTabBarView: Bool {
        if self is UITabBar {
            return true
        }
        let className = String(describing: type(of: self))
        return className.contains("FloatingTabBar")
    }

    func allTabBarViews() -> [UIView] {
        if isTabBarView {
            return [self]
        }
        return subviews.flatMap { $0.allTabBarViews() }
    }
}
