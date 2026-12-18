import Foundation
import UIKit

protocol LeftJustifiedTextTableViewCellViewModelProtocol {
    var titleText: String { get set }
    var font: UIFont? { get set }
    var horizConstraint: CGFloat { get set }
    var titleLeadingOffset: CGFloat? { get set }
    var centerYOffset: CGFloat? { get set }
    var supportingButtonTitle: String? { get set }
    var supportingButtonTrailingOffset: CGFloat? { get set }
    var showBackgroundView: Bool { get set }
    var maskedCorners: MaskedCorners? { get set }
    var hideSeparator: Bool { get }
    var delegate: LeftJustifiedTextTableViewCellViewModelDelegate? { get set }

    func supportingButtonTapped()
}

protocol LeftJustifiedTextTableViewCellViewModelDelegate: AnyObject {
    func leftJustifiedTextTableViewCellViewModelSupportingButtonTapped(
        _ leftJustifiedTextTableViewCellViewModel: LeftJustifiedTextTableViewCellViewModelProtocol?
    )
}

class LeftJustifiedTextTableViewCellViewModel: LeftJustifiedTextTableViewCellViewModelProtocol {
    // MARK: - Init

    init(
        title: String,
        font: UIFont? = MavenFonts.latoMedium.withSize(15),
        horizConstraint: CGFloat = 6,
        titleLeadingOffset: CGFloat? = nil,
        centerYOffset: CGFloat? = nil,
        supportingButtonTitle: String? = nil,
        supportingButtonTrailingOffset: CGFloat? = nil,
        showBackgroundView: Bool = true,
        maskedCorners: MaskedCorners? = nil,
        overrideHideSeparator: Bool = false,
        delegate: LeftJustifiedTextTableViewCellViewModelDelegate? = nil
    ) {
        titleText = title
        self.font = font
        self.horizConstraint = horizConstraint
        self.titleLeadingOffset = titleLeadingOffset
        self.centerYOffset = centerYOffset
        self.supportingButtonTitle = supportingButtonTitle
        self.supportingButtonTrailingOffset = supportingButtonTrailingOffset
        self.showBackgroundView = showBackgroundView
        self.maskedCorners = maskedCorners
        self.overrideHideSeparator = overrideHideSeparator
        self.delegate = delegate
    }

    // MARK: - Private Properties

    private var overrideHideSeparator: Bool

    // MARK: - Public Properties

    var titleText: String

    var font: UIFont?

    var horizConstraint: CGFloat

    var titleLeadingOffset: CGFloat?

    var centerYOffset: CGFloat?

    var supportingButtonTitle: String?

    var supportingButtonTrailingOffset: CGFloat?

    var showBackgroundView: Bool

    var maskedCorners: MaskedCorners?

    var hideSeparator: Bool {
        guard !overrideHideSeparator else {
            return true
        }

        switch maskedCorners {
        case .top, .all:
            return true
        default:
            return false
        }
    }

    weak var delegate: LeftJustifiedTextTableViewCellViewModelDelegate?

    // MARK: - Public Methods

    func supportingButtonTapped() {
        delegate?.leftJustifiedTextTableViewCellViewModelSupportingButtonTapped(self)
    }
}
