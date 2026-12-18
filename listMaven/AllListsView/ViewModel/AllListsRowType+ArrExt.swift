import Foundation

extension Array where Element == AllListsRowType {
    // MARK: - Public methods

    func getIndexOfList(withId uuid: String) -> Int? {
        firstIndex {
            guard case let .list(row) = $0 else {
                return false
            }

            return row.list.uuid == uuid
        }
    }

    func getList(at indexPath: IndexPath) -> List? {
        guard
            indices.contains(indexPath.row),
            case let .list(row) = self[indexPath.row]
        else {
            return nil
        }

        return row.list
    }

    func getIndexPathOfList(_ list: List) -> IndexPath? {
        guard
            let listId = list.uuid,
            let index = getIndexOfList(withId: listId)
        else {
            return nil
        }

        return IndexPath(row: index, section: 0)
    }
}
