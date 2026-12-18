import Foundation
import UIKit

protocol MavenImageProtocol {
    func get(_ imageName: ImageName) -> UIImage?
}

enum ImageName: CaseIterable {
    case abstractedLogo
    case alertDestructive
    case appleLogo
    case arrowDownGray
    case arrowLeft
    case arrowLeftHighlighted
    case arrowRightGray
    case categories
    case categoriesExtraDark
    case categoriesHero
    case categoryAlcohol
    case categoryBakery
    case categoryBeverages
    case categoryCannedGoods
    case categoryCondiments
    case categoryDairy
    case categoryDeli
    case categoryFish
    case categoryFrozen
    case categoryFruits
    case categoryHealthBeauty
    case categoryMeat
    case categoryOther
    case categoryPaperGoods
    case categoryPets
    case categoryProduce
    case categorySnacks
    case categorySpicesBaking
    case categoryVegetables
    case checkmark
    case checkmarkSmallWhite
    case checkmarkSmallGray
    case cloud
    case close
    case closeHighlighted
    case copy
    case edit
    case email
    case externalLink
    case fullLogo
    case gear
    case gearHighlighted
    case googleLogo
    case groceryBasketHero
    case handle
    case info
    case itemReorder
    case listHero
    case listsHero
    case logo
    case magnifyingGlass
    case manOnPhoneHero
    case more
    case moreGray
    case moreHighlighted
    case notesPrimary
    case notesSecondary
    case notesTertiary
    case notesQuaternary
    case overviewList
    case overviewLists
    case overviewSend
    case pen
    case plus
    case plusGray
    case plusHighlighted
    case plusSmallGray
    case plusSmallWhite
    case quantity
    case quantityExtraDark
    case quantityListViewItemPropChecked
    case quantityTypesHero
    case questionMark
    case questionMarkHighlighted
    case recent
    case recentHighlighted
    case send
    case sendViaListMavenHero
    case sortVertical
    case squircleCheckmarkGray
    case squircleCheckmarkPrimary
    case squircleUnfilled
    case sync
    case trash
    case undoPrimary
    case womanCartHero
}

// swiftlint:disable type_body_length
class MavenImage: MavenImageProtocol {
    // MARK: - Public Properties

    var mavenTheme: MavenThemeProtocol = MavenTheme.shared

    // MARK: - Public Methods

    func get(_ imageName: ImageName) -> UIImage? {
        guard let assetName = themeMapping[imageName]?[mavenTheme.theme] else {
            return nil
        }

        return UIImage(named: assetName.rawValue)
    }

    // MARK: - Private properties

    private var themeMapping: [ImageName: [Theme: AssetName]] {
        ImageName.allCases.reduce(into: [ImageName: [Theme: AssetName]]()) { map, imageName in
            switch imageName {
            case .abstractedLogo:
                map[imageName] = [
                    .dark: .abstractedLogoDark,
                    .light: .abstractedLogoLight
                ]
            case .alertDestructive:
                map[imageName] = [
                    .dark: .alertDestructive,
                    .light: .alertDestructive
                ]
            case .appleLogo:
                map[imageName] = [
                    .dark: .appleLogoWhite,
                    .light: .appleLogoWhite
                ]
            case .arrowDownGray:
                map[imageName] = [
                    .dark: .arrowDownDarkGray,
                    .light: .arrowDownLightGray
                ]
            case .arrowLeft:
                map[imageName] = [
                    .dark: .arrowLeftWhite,
                    .light: .arrowLeftBlack
                ]
            case .arrowLeftHighlighted:
                map[imageName] = [
                    .dark: .arrowLeftHighlightedWhite,
                    .light: .arrowLeftHighlightedBlack
                ]
            case .arrowRightGray:
                map[imageName] = [
                    .dark: .arrowRightDarkGray,
                    .light: .arrowRightLightGray
                ]
            case .categories:
                map[imageName] = [
                    .dark: .categoriesWhite,
                    .light: .categoriesBlack
                ]
            case .categoriesExtraDark:
                map[imageName] = [
                    .dark: .categoriesGrayExtraDark,
                    .light: .categoriesGrayExtraLight
                ]
            case .categoriesHero:
                map[imageName] = [
                    .dark: .categoriesHero,
                    .light: .categoriesHero
                ]
            case .categoryAlcohol:
                map[imageName] = [
                    .dark: .categoryAlcohol,
                    .light: .categoryAlcohol
                ]
            case .categoryBakery:
                map[imageName] = [
                    .dark: .categoryBakery,
                    .light: .categoryBakery
                ]
            case .categoryBeverages:
                map[imageName] = [
                    .dark: .categoryBeverages,
                    .light: .categoryBeverages
                ]
            case .categoryCannedGoods:
                map[imageName] = [
                    .dark: .categoryCannedGoods,
                    .light: .categoryCannedGoods
                ]
            case .categoryCondiments:
                map[imageName] = [
                    .dark: .categoryCondiments,
                    .light: .categoryCondiments
                ]
            case .categoryDairy:
                map[imageName] = [
                    .dark: .categoryDairy,
                    .light: .categoryDairy
                ]
            case .categoryDeli:
                map[imageName] = [
                    .dark: .categoryDeli,
                    .light: .categoryDeli
                ]
            case .categoryFish:
                map[imageName] = [
                    .dark: .categoryFish,
                    .light: .categoryFish
                ]
            case .categoryFrozen:
                map[imageName] = [
                    .dark: .categoryFrozen,
                    .light: .categoryFrozen
                ]
            case .categoryFruits:
                map[imageName] = [
                    .dark: .categoryFruits,
                    .light: .categoryFruits
                ]
            case .categoryHealthBeauty:
                map[imageName] = [
                    .dark: .categoryHealthBeauty,
                    .light: .categoryHealthBeauty
                ]
            case .categoryMeat:
                map[imageName] = [
                    .dark: .categoryMeat,
                    .light: .categoryMeat
                ]
            case .categoryOther:
                map[imageName] = [
                    .dark: .categoryOther,
                    .light: .categoryOther
                ]
            case .categoryPaperGoods:
                map[imageName] = [
                    .dark: .categoryPaperGoods,
                    .light: .categoryPaperGoods
                ]
            case .categoryPets:
                map[imageName] = [
                    .dark: .categoryPets,
                    .light: .categoryPets
                ]
            case .categoryProduce:
                map[imageName] = [
                    .dark: .categoryProduce,
                    .light: .categoryProduce
                ]
            case .categorySnacks:
                map[imageName] = [
                    .dark: .categorySnacks,
                    .light: .categorySnacks
                ]
            case .categorySpicesBaking:
                map[imageName] = [
                    .dark: .categorySpicesBaking,
                    .light: .categorySpicesBaking
                ]
            case .categoryVegetables:
                map[imageName] = [
                    .dark: .categoryVegetables,
                    .light: .categoryVegetables
                ]
            case .checkmark:
                map[imageName] = [
                    .dark: .checkmarkWhite,
                    .light: .checkmarkBlack
                ]
            case .checkmarkSmallWhite:
                map[imageName] = [
                    .dark: .checkmarkSmallWhite,
                    .light: .checkmarkSmallWhite
                ]
            case .checkmarkSmallGray:
                map[imageName] = [
                    .dark: .checkmarkSmallGrayDark,
                    .light: .checkmarkSmallGrayLight
                ]
            case .cloud:
                map[imageName] = [
                    .dark: .cloudWhite,
                    .light: .cloudBlack
                ]
            case .close:
                map[imageName] = [
                    .dark: .closeDarkGray,
                    .light: .closeLightGray
                ]
            case .closeHighlighted:
                map[imageName] = [
                    .dark: .closeHighlightedDarkGray,
                    .light: .closeHighlightedLightGray
                ]
            case .copy:
                map[imageName] = [
                    .dark: .copyDarkGray,
                    .light: .copyLightGray
                ]
            case .edit:
                map[imageName] = [
                    .dark: .editWhite,
                    .light: .editBlack
                ]
            case .email:
                map[imageName] = [
                    .dark: .emailWhite,
                    .light: .emailBlack
                ]
            case .externalLink:
                map[imageName] = [
                    .dark: .externalLinkDarkGray,
                    .light: .externalLinkLightGray
                ]
            case .fullLogo:
                map[imageName] = [
                    .dark: .fullLogoWhite,
                    .light: .fullLogoBlack
                ]
            case .gear:
                map[imageName] = [
                    .dark: .gearWhite,
                    .light: .gearBlack
                ]
            case .gearHighlighted:
                map[imageName] = [
                    .dark: .gearHighlightedWhite,
                    .light: .gearHighlightedBlack
                ]
            case .googleLogo:
                map[imageName] = [
                    .dark: .googleLogo,
                    .light: .googleLogo
                ]
            case .groceryBasketHero:
                map[imageName] = [
                    .dark: .groceryBasketHeroDarkGray,
                    .light: .groceryBasketHeroLightGray
                ]
            case .handle:
                map[imageName] = [
                    .dark: .handleDarkGray,
                    .light: .handleLightGray
                ]
            case .info:
                map[imageName] = [
                    .dark: .infoWhite,
                    .light: .infoBlack
                ]
            case .itemReorder:
                map[imageName] = [
                    .dark: .itemReorderWhite,
                    .light: .itemReorderBlack
                ]
            case .listHero:
                map[imageName] = [
                    .dark: .listHeroBlack,
                    .light: .listHeroWhite
                ]
            case .listsHero:
                map[imageName] = [
                    .dark: .listsHeroBlack,
                    .light: .listsHeroWhite
                ]
            case .logo:
                map[imageName] = [
                    .dark: .logo,
                    .light: .logo
                ]
            case .magnifyingGlass:
                map[imageName] = [
                    .dark: .magnifyingGlassWhite,
                    .light: .magnifyingGlassBlack
                ]
            case .manOnPhoneHero:
                map[imageName] = [
                    .dark: .manOnPhoneHeroDark,
                    .light: .manOnPhoneHeroLight
                ]
            case .more:
                map[imageName] = [
                    .dark: .moreWhite,
                    .light: .moreBlack
                ]
            case .moreGray:
                map[imageName] = [
                    .dark: .moreDarkGray,
                    .light: .moreLightGray
                ]
            case .moreHighlighted:
                map[imageName] = [
                    .dark: .moreHighlightedWhite,
                    .light: .moreHighlightedBlack
                ]
            case .notesPrimary:
                map[imageName] = [
                    .dark: .notesPrimaryDark,
                    .light: .notesPrimaryLight
                ]
            case .notesSecondary:
                map[imageName] = [
                    .dark: .notesSecondaryDark,
                    .light: .notesSecondaryLight
                ]
            case .notesTertiary:
                map[imageName] = [
                    .dark: .notesTertiaryDark,
                    .light: .notesTertiaryLight
                ]
            case .notesQuaternary:
                map[imageName] = [
                    .dark: .notesQuaternaryDark,
                    .light: .notesQuaternaryLight
                ]
            case .overviewList:
                map[imageName] = [
                    .dark: .overviewListDark,
                    .light: .overviewListLight
                ]
            case .overviewLists:
                map[imageName] = [
                    .dark: .overviewListsDark,
                    .light: .overviewListsLight
                ]
            case .overviewSend:
                map[imageName] = [
                    .dark: .overviewSendDark,
                    .light: .overviewSendLight
                ]
            case .pen:
                map[imageName] = [
                    .dark: .penWhite,
                    .light: .penBlack
                ]
            case .plus:
                map[imageName] = [
                    .dark: .plusOffWhite,
                    .light: .plusOffBlack
                ]
            case .plusGray:
                map[imageName] = [
                    .dark: .plusDarkGray,
                    .light: .plusLightGray
                ]
            case .plusHighlighted:
                map[imageName] = [
                    .dark: .plusHighlightedWhite,
                    .light: .plusHighlightedBlack
                ]
            case .plusSmallGray:
                map[imageName] = [
                    .dark: .plusSmallDarkGray,
                    .light: .plusSmallLightGray
                ]
            case .plusSmallWhite:
                map[imageName] = [
                    .dark: .plusSmallWhite,
                    .light: .plusSmallWhite
                ]
            case .quantity:
                map[imageName] = [
                    .dark: .quantityWhite,
                    .light: .quantityBlack
                ]
            case .quantityExtraDark:
                map[imageName] = [
                    .dark: .quantityGrayExtraDark,
                    .light: .quantityGrayExtraLight
                ]
            case .quantityListViewItemPropChecked:
                map[imageName] = [
                    .dark: .quantityListViewItemPropCheckedDark,
                    .light: .quantityListViewItemPropCheckedLight
                ]
            case .quantityTypesHero:
                map[imageName] = [
                    .dark: .quantityTypesHeroDark,
                    .light: .quantityTypesHeroLight
                ]
            case .questionMark:
                map[imageName] = [
                    .dark: .questionMarkDarkGray,
                    .light: .questionMarkLightGray
                ]
            case .questionMarkHighlighted:
                map[imageName] = [
                    .dark: .questionMarkHighlighted,
                    .light: .questionMarkHighlighted
                ]
            case .recent:
                map[imageName] = [
                    .dark: .recentWhite,
                    .light: .recentBlack
                ]
            case .recentHighlighted:
                map[imageName] = [
                    .dark: .recentWhiteHighlighted,
                    .light: .recentBlackHighlighted
                ]
            case .send:
                map[imageName] = [
                    .dark: .sendWhite,
                    .light: .sendBlack
                ]
            case .sendViaListMavenHero:
                map[imageName] = [
                    .dark: .sendViaListMavenHeroBlack,
                    .light: .sendViaListMavenHeroWhite
                ]
            case .sortVertical:
                map[imageName] = [
                    .dark: .sortVerticalDarkGray,
                    .light: .sortVerticalLightGray
                ]
            case .squircleCheckmarkGray:
                map[imageName] = [
                    .dark: .squircleCheckmarkDarkGray,
                    .light: .squircleCheckmarkLightGray
                ]
            case .squircleCheckmarkPrimary:
                map[imageName] = [
                    .dark: .squircleCheckmarkPrimaryDark,
                    .light: .squircleCheckmarkPrimaryLight
                ]
            case .squircleUnfilled:
                map[imageName] = [
                    .dark: .squircleUnfilledQuaternaryDark,
                    .light: .squircleUnfilledQuaternaryLight
                ]
            case .sync:
                map[imageName] = [
                    .dark: .syncWhite,
                    .light: .syncBlack
                ]
            case .trash:
                map[imageName] = [
                    .dark: .trash,
                    .light: .trash
                ]
            case .undoPrimary:
                map[imageName] = [
                    .dark: .undoPrimaryDark,
                    .light: .undoPrimaryLight
                ]
            case .womanCartHero:
                map[imageName] = [
                    .dark: .womanCartHeroDarkGray,
                    .light: .womanCartHeroLightGray
                ]
            }
        }
    }

    // MARK: - Enum

    private enum AssetName: String {
        case abstractedLogoDark
        case abstractedLogoLight
        case alertDestructive
        case appleLogoWhite
        case arrowDownDarkGray
        case arrowDownLightGray
        case arrowLeftBlack
        case arrowLeftHighlightedBlack
        case arrowLeftHighlightedWhite
        case arrowLeftWhite
        case arrowRightDarkGray
        case arrowRightLightGray
        case categoriesBlack
        case categoriesGrayExtraDark
        case categoriesGrayExtraLight
        case categoriesHero
        case categoriesWhite
        case categoryAlcohol
        case categoryBakery
        case categoryBeverages
        case categoryCannedGoods
        case categoryCondiments
        case categoryDairy
        case categoryDeli
        case categoryFish
        case categoryFrozen
        case categoryFruits
        case categoryHealthBeauty
        case categoryMeat
        case categoryOther
        case categoryPaperGoods
        case categoryPets
        case categoryProduce
        case categorySnacks
        case categorySpicesBaking
        case categoryVegetables
        case checkmarkBlack
        case checkmarkSmallGrayDark
        case checkmarkSmallGrayLight
        case checkmarkSmallWhite
        case checkmarkWhite
        case cloudBlack
        case cloudWhite
        case closeDarkGray
        case closeHighlightedDarkGray
        case closeHighlightedLightGray
        case closeLightGray
        case copyDarkGray
        case copyLightGray
        case editBlack
        case editWhite
        case emailBlack
        case emailWhite
        case externalLinkDarkGray
        case externalLinkLightGray
        case fullLogoBlack
        case fullLogoWhite
        case gearBlack
        case gearHighlightedBlack
        case gearHighlightedWhite
        case gearWhite
        case googleLogo
        case groceryBasketHeroDarkGray
        case groceryBasketHeroLightGray
        case handleDarkGray
        case handleLightGray
        case itemReorderBlack
        case itemReorderWhite
        case infoBlack
        case infoWhite
        case listHeroBlack
        case listHeroWhite
        case listsHeroBlack
        case listsHeroWhite
        case logo
        case magnifyingGlassBlack
        case magnifyingGlassWhite
        case manOnPhoneHeroDark
        case manOnPhoneHeroLight
        case moreBlack
        case moreDarkGray
        case moreHighlightedBlack
        case moreHighlightedWhite
        case moreLightGray
        case moreWhite
        case notesPrimaryDark
        case notesPrimaryLight
        case notesQuaternaryDark
        case notesQuaternaryLight
        case notesSecondaryDark
        case notesSecondaryLight
        case notesTertiaryDark
        case notesTertiaryLight
        case overviewListDark
        case overviewListLight
        case overviewListsDark
        case overviewListsLight
        case overviewSendDark
        case overviewSendLight
        case penBlack
        case penWhite
        case plusOffBlack
        case plusDarkGray
        case plusHighlightedBlack
        case plusHighlightedWhite
        case plusLightGray
        case plusOffWhite
        case plusSmallDarkGray
        case plusSmallLightGray
        case plusSmallWhite
        case quantityBlack
        case quantityGrayExtraDark
        case quantityGrayExtraLight
        case quantityListViewItemPropCheckedDark
        case quantityListViewItemPropCheckedLight
        case quantityTypesHeroDark
        case quantityTypesHeroLight
        case quantityWhite
        case questionMarkDarkGray
        case questionMarkHighlighted
        case questionMarkLightGray
        case recentBlack
        case recentBlackHighlighted
        case recentWhite
        case recentWhiteHighlighted
        case sendBlack
        case sendWhite
        case sendViaListMavenHeroBlack
        case sendViaListMavenHeroWhite
        case sortVerticalDarkGray
        case sortVerticalLightGray
        case syncBlack
        case syncWhite
        case squircleCheckmarkDarkGray
        case squircleCheckmarkLightGray
        case squircleCheckmarkPrimaryDark
        case squircleCheckmarkPrimaryLight
        case squircleUnfilledQuaternaryDark
        case squircleUnfilledQuaternaryLight
        case trash
        case undoPrimaryDark
        case undoPrimaryLight
        case womanCartHeroDarkGray
        case womanCartHeroLightGray
    }
}
