import UIKit

extension UITableView {
    // MARK: - Public Properties

    var visibleHeight: CGFloat {
        visibleCells
            .map { $0.bounds.height }
            .reduce(0, +)
    }

    // MARK: - Public Methods

    func addFooterLineView(
        height: CGFloat = 1,
        backgroundColor: UIColor = .systemGray4
    ) {
        tableFooterView = TableFooterLineView(
            self,
            height: height,
            backgroundColor: backgroundColor)
    }

    func registerCells(_ cellTypes: [UITableViewCell.Type]) {
        cellTypes.forEach {
            registerCell(ofType: $0)
        }
    }

    func registerCell(
        ofType cellType: UITableViewCell.Type
    ) {
        let name = String(describing: cellType.self)
        let nib = UINib(nibName: name, bundle: nil)
        register(nib, forCellReuseIdentifier: name)
    }

    func registerHeaderFooter(
        ofType headerFooterType: UITableViewHeaderFooterView.Type
    ) {
        let name = String(describing: headerFooterType.self)
        let nib = UINib(nibName: name, bundle: nil)
        register(nib, forHeaderFooterViewReuseIdentifier: name)
    }

    func dequeueTypedCell<T: UITableViewCell>() -> T {
        dequeueReusableCell(
            withIdentifier: String(describing: T.self))
        as! T // swiftlint:disable:this force_cast
    }

    func dequeueTypedCell<T: UITableViewCell>(at indexPath: IndexPath) -> T {
        dequeueReusableCell(
            withIdentifier: String(describing: T.self),
            for: indexPath) as! T // swiftlint:disable:this force_cast
    }

    func dequeueTypedHeaderFooterView<T: UITableViewHeaderFooterView>() -> T? {
        dequeueReusableHeaderFooterView(
            withIdentifier: String(describing: T.self)) as? T
    }

    func indexPathExists(indexPath: IndexPath) -> Bool {
        if indexPath.section >= self.numberOfSections {
            return false
        }
        if indexPath.row >= self.numberOfRows(inSection: indexPath.section) {
            return false
        }

        return true
    }

    func turnOffSectionHeaderSpacingIfNeeded() {
        if #available(iOS 15, *) {
            sectionHeaderTopPadding = 0.0
        }
    }

    func setBackgroundToEmptyState(
        titleText: NSAttributedString? = nil,
        imageName: ImageName? = nil
    ) {
        backgroundView = TableViewEmptyStateView().create(
            tableView: self,
            titleText: titleText,
            imageName: imageName)
    }

    func removeBackground() {
        backgroundView = nil
    }
}
