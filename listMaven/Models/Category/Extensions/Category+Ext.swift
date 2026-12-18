import Foundation
import Mixpanel

extension Category {
    // MARK: - Properties

    var displayName: String? {
        name?.localizedCapitalized
    }

    var toPropertiesDict: [String: MixpanelType] {
        [
            Category.Key.uuid.rawValue: uuid ?? "nil",
            Category.Key.name.rawValue: name?.sanitized ?? "nil"
        ]
    }

    // MARK: - Static Methods

    static func generate(
        uuid: String? = nil,
        name: String,
        commonCategory: CommonCategory? = nil
    ) -> Category {
        Category(
            uuid: uuid ?? UUID().uuidString,
            name: name,
            commonCategory: commonCategory ?? .general)
    }

    // MARK: - Methods

    func getAssociatedImageName() -> ImageName {
        let commonCategory = self.commonCategory ?? CommonCategory.getFrom(name)
        return commonCategory.mavenImageName ?? .categoryOther
    }
}
