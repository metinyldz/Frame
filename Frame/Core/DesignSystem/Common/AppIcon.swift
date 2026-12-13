//
//  AppIcon.swift
//  Frame
//
//  Created by Metin Yıldız on 3.11.2026.
//

import SwiftUI

enum AppIcon {
    static let appIcon = Image(.appLogo)

    enum common {
        static let personPlaceholder = Image(.personPlaceholder)
        static let posterPlaceholderFilmCard = Image(.posterPlaceholderFilmCard)
    }

    enum icons {
        static let arrowClockwise = Image(.iconArrowClockwise)
        static let bolt = Image(.iconBolt)
        static let calendar = Image(.iconCalendar)
        static let checkmark = Image(.iconCheckmark)
        static let chevronLeft = Image(.iconChevronLeft)
        static let chevronRight = Image(.iconChevronRight)
        static let clock = Image(.iconClock)
        static let cup = Image(.iconCup)
        static let faceSmiling = Image(.iconFaceSmiling)
        static let film = Image(.iconFilm)
        static let heart = Image(.iconHeart)
        static let heartFill = Image(.iconHeartFill)
        static let mappin = Image(.iconMappin)
        static let moon = Image(.iconMoon)
        static let person = Image(.iconPerson)
        static let photo = Image(.iconPhoto)
        static let shuffle = Image(.iconShuffle)
        static let sidebarLeft = Image(.iconSidebarLeft)
        static let sparkles = Image(.iconSparkles)
        static let starFill = Image(.iconStarFill)
        static let tv = Image(.iconTv)
        static let wifiSlash = Image(.iconWifiSlash)
        static let xmark = Image(.iconXmark)
    }

    enum mainTab {
        enum explore {
            static let personPlaceholder = Image(.personPlaceholder)
        }

        enum tabIcons {
            static let dice = Image(.iconDice)
            static let diceFill = Image(.iconDiceFill)
            static let heart = Image(.iconHeart)
            static let heartFill = Image(.iconHeartFill)
            static let magnifyingglass = Image(.iconMagnifyingglass)
            static let magnifyingglassFill = Image(.iconMagnifyingglassFill)
            static let playRectangle = Image(.iconPlayRectangle)
            static let playRectangleFill = Image(.iconPlayRectangleFill)
        }
    }

    enum onboarding {
        static let discoverEN = Image(.onboardingDiscoverEN)
        static let discoverTR = Image(.onboardingDiscoverTR)
        static let favoritesHeroEN = Image(.onboardingFavoritesHeroEN)
        static let favoritesHeroTR = Image(.onboardingFavoritesHeroTR)
    }
}
