import Foundation
import UIKit

protocol RadioButtonOptionsViewModelDelegate: AnyObject {
    func radioButtonOptionsViewModel(
        _ radioButtonOptionsViewModel: BottomCardModalViewModelProtocol,
        optionSelected option: RadioOption,
        tag: Int?
    )
}

class RadioButtonOptionsViewModel: BottomCardModalViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        options: [RadioOption],
        tag: Int? = nil,
        delegate: RadioButtonOptionsViewModelDelegate? = nil
    ) {
        self.titleText = title
        self.dataSource = options
        self.tag = tag
        self.delegate = delegate
    }

    // MARK: - Private properties

    private var spacingUnderneathTableView: CGFloat {
        let safeAreaBottomHeight = mavenUtils.getSafeAreaBottomHeight()
        return safeAreaBottomHeight == 0 ? 15 : safeAreaBottomHeight
    }

    private var rowHeight: CGFloat = 40

    private var tag: Int?

    // MARK: - Public Properties

    var dataSource: [RadioOption]

    var titleText: String

    var numberOfSections: Int = 1

    var showCloseButton = true

    var screenTimeoutMinutes: Double = 3

    var cellTypes: [UITableViewCell.Type] {
        [RadioButtonOptionTableViewCell.self]
    }

    var contentHeight: CGFloat {
        rowHeight * CGFloat(dataSource.count) + spacingUnderneathTableView
    }

    var tableViewTopConstraint: BottomCardModalViewController.TableViewTopConstraint = .normal

    var mavenUtils: MavenUtilsProtocol = MavenUtils()

    var colors: MavenColorsProtocol = MavenColors()

    weak var delegate: RadioButtonOptionsViewModelDelegate?

    weak var viewControllerDelegate: BottomCardModalViewModelViewControllerDelegate?

    // MARK: - Public Methods

    func numberOfRowsInSection(_ section: Int) -> Int {
        dataSource.count
    }

    func getCell(
        at indexPath: IndexPath,
        tableView: UITableView
    ) -> UITableViewCell {
        let cell: RadioButtonOptionTableViewCell = tableView.dequeueTypedCell(at: indexPath)
        cell.viewModel = getRadioButtonOptionTableViewCellViewModel(at: indexPath)
        return cell
    }

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        rowHeight
    }

    func rowSelected(at indexPath: IndexPath) {
        guard isOptionNotAlreadySelected(at: indexPath) else {
            return
        }

        var option: RadioOption?
        dataSource.enumerated().forEach { index, element in
            guard index == indexPath.row else {
                dataSource[index].selected = false
                return
            }

            option = element
            dataSource[index].selected = true
        }

        if let option = option {
            viewControllerDelegate?.bottomCardModalViewModelReloadTableView(self)
            delegate?.radioButtonOptionsViewModel(self, optionSelected: option, tag: tag)
            viewControllerDelegate?.bottomCardModalViewModelDismissSelf(self, completion: nil)
        }
    }

    func rowHighlighted(at indexPath: IndexPath) {
        let color = colors.get(.highlightedSecondary)
        viewControllerDelegate?.bottomCardModalViewModel(
            self,
            setCellBackgroundColorTo: color,
            at: indexPath)
    }

    func rowUnhighlighted(at indexPath: IndexPath) {
        viewControllerDelegate?.bottomCardModalViewModel(
            self,
            setCellBackgroundColorTo: .clear,
            at: indexPath)
    }

    // MARK: - Private Methods

    private func getRadioButtonOptionTableViewCellViewModel(
        at indexPath: IndexPath
    ) -> RadioButtonOptionTableViewCellViewModelProtocol {
        let optionData = dataSource[indexPath.row]
        return RadioButtonOptionTableViewCellViewModel(radioOption: optionData)
    }

    private func isOptionNotAlreadySelected(at indexPath: IndexPath) -> Bool {
        !dataSource[indexPath.row].selected
    }
}
