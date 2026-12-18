import UIKit

class TableFooterLineView: UIView {
    init(
        _ tableView: UITableView,
        height: CGFloat = 1,
        backgroundColor: UIColor = .systemGray4
    ) {
        super.init(
            frame:
                CGRect(
                    x: 0,
                    y: 0,
                    width: tableView.bounds.width,
                    height: height))

        self.backgroundColor = backgroundColor
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }
}
