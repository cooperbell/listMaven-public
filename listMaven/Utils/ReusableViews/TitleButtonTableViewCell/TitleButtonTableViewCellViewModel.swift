import Foundation
import UIKit

protocol TitleButtonTableViewCellViewModelProtocol {
    var titleText: String { get }
    var titleTextColor: MavenColor { get }
    var titleFont: UIFont? { get }
    var hideSubtitle: Bool { get }
    var subtitleText: String? { get }
    var subtitleTextColor: MavenColor? { get }
    var subtitleFont: UIFont? { get }
    var buttonInteractionEnabled: Bool { get set }
    var rightButtonImageName: ImageName? { get }
    var rightButtonImageHighlightedName: ImageName? { get }
    var rightButtonMenu: UIMenu? { get }
    var isUserInteractionEnabled: Bool { get }
    var maskedCorners: MaskedCorners? { get set }
    var showBottomSeparator: Bool { get }
    var showHighlightChange: Bool { get }
    var tag: Int? { get set }
}

class TitleButtonTableViewCellViewModel: TitleButtonTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        subtitle: String? = nil,
        buttonType: ButtonType? = nil,
        buttonInteractionEnabled: Bool = false,
        menuActions: [UIAction]? = nil,
        actionType: ActionType = .normal,
        interactionStyle: InteractionStyle = .normal,
        maskedCorners: MaskedCorners? = nil,
        tag: Int? = nil
    ) {
        self.title = title
        self.subtitle = subtitle
        self.buttonType = buttonType
        self.buttonInteractionEnabled = buttonInteractionEnabled
        self.menuActions = menuActions
        self.interactionStyle = interactionStyle
        self.maskedCorners = maskedCorners
        self.actionType = actionType
        self.tag = tag
    }

    // MARK: - Structs

    enum InteractionStyle {
        case normal
        case disabled
    }

    enum ActionType {
        case normal
        case destructive
    }

    enum ButtonType {
        case arrow
        case checkmark
        case copy
        case externalLink
        case questionMark
        case sortVertical
        case trash

        var associatedImageName: ImageName {
            switch self {
            case .arrow:
                return .arrowRightGray
            case .checkmark:
                return .checkmark
            case .copy:
                return .copy
            case .externalLink:
                return .externalLink
            case .questionMark:
                return .questionMark
            case .sortVertical:
                return .sortVertical
            case .trash:
                return .trash
            }
        }
    }

    // MARK: - Private properties

    private let title: String

    private let subtitle: String?

    private let actionType: ActionType

    private let buttonType: ButtonType?

    private let menuActions: [UIAction]?

    private let interactionStyle: InteractionStyle

    // MARK: - Public properties

    var titleText: String {
        title
    }

    var titleTextColor: MavenColor {
        guard interactionStyle != .disabled else {
            return .labelSecondary
        }

        return actionType == .destructive ? .destructive : .labelPrimary
    }

    var titleFont: UIFont? {
        MavenFonts.latoMedium.withSize(15)
    }

    var hideSubtitle: Bool {
        subtitle == nil
    }

    var subtitleText: String? {
        subtitle
    }

    var subtitleTextColor: MavenColor? {
        .labelSecondary
    }

    var subtitleFont: UIFont? {
        MavenFonts.latoMedium.withSize(15)
    }

    var buttonInteractionEnabled: Bool

    var rightButtonImageName: ImageName? {
        buttonType?.associatedImageName
    }

    var rightButtonImageHighlightedName: ImageName? {
        buttonType?.associatedImageName
    }

    var rightButtonMenu: UIMenu? {
        guard let menuActions = menuActions else {
            return nil
        }

        return UIMenu(children: menuActions)
    }

    var isUserInteractionEnabled: Bool {
        interactionStyle != .disabled
    }

    var maskedCorners: MaskedCorners?

    var showBottomSeparator: Bool {
        maskedCorners == nil || maskedCorners == .top
    }

    var showHighlightChange: Bool {
        menuActions == nil
    }

    var tag: Int?
}
