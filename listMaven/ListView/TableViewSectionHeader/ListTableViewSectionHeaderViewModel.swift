import Foundation
import UIKit

protocol ListTableViewSectionHeaderViewModelProtocol {
    var titleText: String? { get }
    var categoryImageName: ImageName { get }
    var itemCountText: String { get }
    var optionsButtonMenu: UIMenu { get }
    var collapseArrowImageName: ImageName { get }
    var showOptionsButton: Bool { get set }
    var delegate: ListTableViewSectionHeaderViewModelDelegate? { get set }

    func optionsButtonTapped()
    func gestureViewTapped()
    func gestureViewLongPressed()
}

protocol ListTableViewSectionHeaderViewModelDelegate: AnyObject {
    func listTableViewSectionHeaderViewModelCollapseButtonTapped(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
        id: Int
    )

    func listTableViewSectionHeaderViewModel(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
        id: Int,
        optionSelected: SectionOption
    )

    func listTableViewSectionHeaderViewModelOptionsButtonTapped(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
        id: Int
    )

    func listTableViewSectionHeaderViewModelLongPressed(
        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol
    )
}

class ListTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol {
    // MARK: - Init

    init(
        identifier: Int,
        sectionType: ListViewSectionType,
        itemCount: Int,
        collapsed: Bool,
        shouldShowUncheckAllOption: Bool,
        showOptionsButton: Bool = true,
        delegate: ListTableViewSectionHeaderViewModelDelegate? = nil
    ) {
        self.identifier = identifier
        self.sectionType = sectionType
        self.itemCount = itemCount
        self.showUncheckAllOption = shouldShowUncheckAllOption
        self.collapsed = collapsed
        self.showOptionsButton = showOptionsButton
        self.delegate = delegate
    }

    // MARK: - Private properties

    private let identifier: Int

    private var sectionType: ListViewSectionType

    private var itemCount: Int

    private var showUncheckAllOption: Bool

    private var collapsed: Bool

    // MARK: - Public properties

    var titleText: String? {
        sectionType.displayValue
    }

    var categoryImageName: ImageName {
        sectionType.associatedImageName
    }

    var itemCountText: String {
        itemCount.asFormattedString ?? itemCount.asString
    }
    
    var collapseArrowImageName: ImageName {
        collapsed ? .arrowRightGray : .arrowDownGray
    }

    var optionsButtonMenu: UIMenu {
        let actions = buildMenuActions()
        return UIMenu(children: actions)
    }

    var showOptionsButton: Bool

    var mavenImage: MavenImageProtocol = MavenImage()

    var mavenTheme: MavenThemeProtocol = MavenTheme.shared

    weak var delegate: ListTableViewSectionHeaderViewModelDelegate?

    // MARK: - Public Methods

    func optionsButtonTapped() {
        delegate?.listTableViewSectionHeaderViewModelOptionsButtonTapped(self, id: identifier)
    }

    func gestureViewTapped() {
        delegate?.listTableViewSectionHeaderViewModelCollapseButtonTapped(self, id: identifier)
    }

    func gestureViewLongPressed() {
        delegate?.listTableViewSectionHeaderViewModelLongPressed(self)
    }

    // MARK: - Private Methods

    private func buildMenuActions() -> [UIAction] {
        SectionOption.allCases.compactMap {
            if $0 == .uncheckAll, !showUncheckAllOption {
                return nil
            }

            if sectionType == .uncategorized, $0 == .reorder || $0 == .addItem {
                return nil
            }

            return buildUIMenuElement(from: $0)
        }
    }

    private func buildUIMenuElement(
        from option: SectionOption
    ) -> UIAction {
        let action = UIAction(title: option.title) { _ in
            self.delegate?.listTableViewSectionHeaderViewModel(
                self,
                id: self.identifier,
                optionSelected: option)
        }

        if let attributes = option.attributes {
            action.attributes = attributes
        }

        if let imageName = option.getImageName(theme: mavenTheme) {
            action.image = mavenImage.get(imageName)
        }

        return action
    }
}
