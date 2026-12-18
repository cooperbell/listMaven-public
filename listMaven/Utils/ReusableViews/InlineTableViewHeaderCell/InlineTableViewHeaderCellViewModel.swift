import Foundation
import UIKit

protocol InlineTableViewHeaderCellViewModelProtocol {
    var titleText: String { get set }
    var titleLabelLeadingConstraint: CGFloat? { get set }
    var supportingButtonImageName: ImageName? { get set }

    func supportingButtonTapped()
}

protocol InlineTableViewHeaderCellViewModelDelegate: AnyObject {
    func inlineTableViewHeaderCellViewModelSupportingButtonTapped(
        _ inlineTableViewHeaderCellViewModel: InlineTableViewHeaderCellViewModelProtocol
    )
}

class InlineTableViewHeaderCellViewModel: InlineTableViewHeaderCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        titleLabelLeadingConstraint: CGFloat? = nil,
        supportingButtonImageName: ImageName? = nil,
        delegate: InlineTableViewHeaderCellViewModelDelegate? = nil
    ) {
        self.titleText = title
        self.titleLabelLeadingConstraint = titleLabelLeadingConstraint
        self.supportingButtonImageName = supportingButtonImageName
        self.delegate = delegate
    }

    // MARK: - Public Properties

    var titleText: String

    var titleLabelLeadingConstraint: CGFloat?

    var supportingButtonImageName: ImageName?

    weak var delegate: InlineTableViewHeaderCellViewModelDelegate?

    // MARK: - Public Methods

    func supportingButtonTapped() {
        delegate?.inlineTableViewHeaderCellViewModelSupportingButtonTapped(self)
    }
}
