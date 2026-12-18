import Foundation

enum CommonCategory: String, CaseIterable, Codable {
    case alcohol
    case bakery
    case beverages
    case cannedGoods
    case condiments
    case dairy
    case deli
    case fish
    case frozen
    case fruits
    case general
    case health
    case meat
    case paperGoods
    case pets
    case produce
    case snacks
    case spicesBaking
    case vegetables
}

extension CommonCategory {
    // MARK: - Public properties

    var mavenImageName: ImageName? {
        imageNameMapping[self]
    }

    // MARK: - Static methods

    static func getFrom(
        _ categoryName: String?
    ) -> CommonCategory {
        guard let categoryName = categoryName?.sanitized else {
            return .general
        }

        if categoryName.containsRoots(["fruit", "vegetable"]) {
            return .produce
        }

        return
            rootWordsMapping.keyForFirstValueExactMatch(of: categoryName) ??
            rootWordsMapping.keyForFirstValueContainsWordMatch(of: categoryName) ??
            .general
    }

    // MARK: - Private properties

    private static var rootWordsMapping: [CommonCategory: [String]] {
        CommonCategory.allCases.reduce(into: [CommonCategory: [String]]()) {
            switch $1 {
            case .produce:
                $0[$1] = produceRoots
            case .dairy:
                $0[$1] = dairyRoots
            case .meat:
                $0[$1] = meatRoots
            case .vegetables:
                $0[$1] = vegetablesRoots
            case .snacks:
                $0[$1] = snacksRoots
            case .alcohol:
                $0[$1] = alcoholRoots
            case .health:
                $0[$1] = healthRoots
            case .fruits:
                $0[$1] = fruitsRoots
            case .pets:
                $0[$1] = petsRoots
            case .bakery:
                $0[$1] = bakeryRoots
            case .beverages:
                $0[$1] = beveragesRoots
            case .cannedGoods:
                $0[$1] = cannedGoodsRoots
            case .condiments:
                $0[$1] = condimentsRoots
            case .deli:
                $0[$1] = deliRoots
            case .fish:
                $0[$1] = fishRoots
            case .frozen:
                $0[$1] = frozenRoots
            case .paperGoods:
                $0[$1] = paperGoodsRoots
            case .spicesBaking:
                $0[$1] = spicesBakingRoots
            case .general:
                $0[$1] = [] // swiftlint:disable:this array_constructor
            }
        }
    }

    private var imageNameMapping: [CommonCategory: ImageName] {
        CommonCategory.allCases.reduce(into: [CommonCategory: ImageName]()) {
            var imageName: ImageName
            switch $1 {
            case .general:
                imageName = .categoryOther
            case .produce:
                imageName = .categoryProduce
            case .dairy:
                imageName = .categoryDairy
            case .meat:
                imageName = .categoryMeat
            case .vegetables:
                imageName = .categoryVegetables
            case .snacks:
                imageName = .categorySnacks
            case .alcohol:
                imageName = .categoryAlcohol
            case .health:
                imageName = .categoryHealthBeauty
            case .pets:
                imageName = .categoryPets
            case .bakery:
                imageName = .categoryBakery
            case .beverages:
                imageName = .categoryBeverages
            case .cannedGoods:
                imageName = .categoryCannedGoods
            case .condiments:
                imageName = .categoryCondiments
            case .deli:
                imageName = .categoryDeli
            case .fish:
                imageName = .categoryFish
            case .frozen:
                imageName = .categoryFrozen
            case .fruits:
                imageName = .categoryFruits
            case .paperGoods:
                imageName = .categoryPaperGoods
            case .spicesBaking:
                imageName = .categorySpicesBaking
            }

            $0[$1] = imageName
        }
    }

    private static var bakeryRoots = ["bakery", "bread"]

    private static var beveragesRoots = ["beverage", "drink", "pop", "soda", "juice"]

    private static var cannedGoodsRoots = ["canned good"]

    private static var condimentsRoots = ["condiment"]

    private static var fishRoots = ["fish", "seafood"]

    private static var frozenRoots = ["frozen"]

    private static var deliRoots = ["deli", "delicatessen"]

    private static var produceRoots = ["produce"]

    private static var dairyRoots = ["dairy", "egg", "milk", "cheese"]

    private static var meatRoots = ["meat"]

    private static var vegetablesRoots = ["vegetable"]

    private static var snacksRoots = ["snack", "pantry"]

    private static var spicesBakingRoots = ["spice", "seasoning", "baking"]

    private static var alcoholRoots = ["alcohol"]

    private static var fruitsRoots = ["fruit"]

    private static var paperGoodsRoots = ["paper good"]

    private static var petsRoots = ["pet", "dog", "cat", "animal"]

    private static var healthRoots = [
        "health", "beauty", "pharmacy",
        "household", "hygiene", "toiletries",
        "cleaning", "medicine", "bathroom",
        "personal care"
    ]
}
