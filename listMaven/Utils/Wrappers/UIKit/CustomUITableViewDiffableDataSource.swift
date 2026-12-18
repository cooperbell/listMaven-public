import UIKit

// swiftlint:disable generic_type_name line_length

protocol CustomUITableViewDiffableDataSourceDelegate: AnyObject {
    func customUITableViewDiffableDataSource(canEditRowAt indexPath: IndexPath) -> Bool
}

class CustomUITableViewDiffableDataSource<SectionIdentifierType: Hashable, ItemIdentifierType: Hashable>: UITableViewDiffableDataSource<SectionIdentifierType, ItemIdentifierType> {
    weak var delegate: CustomUITableViewDiffableDataSourceDelegate?

    override func tableView(
        _ tableView: UITableView,
        canEditRowAt indexPath: IndexPath
    ) -> Bool {
        guard let delegate = delegate else {
            return true
        }

        return delegate.customUITableViewDiffableDataSource(canEditRowAt: indexPath)
    }
}
