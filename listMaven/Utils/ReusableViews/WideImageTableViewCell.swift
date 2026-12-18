import UIKit

class CustomImageTableViewCell: UITableViewCell {
    // MARK: -

    @IBOutlet weak var wideImageView: UIImageView!

    // MARK: - Static properties

    static let reuseIdentifier = "WideImageTableViewCell"
    static var nib: UINib {
        return UINib(nibName: "WideImageTableViewCell", bundle: nil)
    }

    static func newInstance() -> CustomImageTableViewCell {
        return nib.instantiate(withOwner: nil, options: nil).first
            as! CustomImageTableViewCell // swiftlint:disable:this force_cast
    }

    // MARK: -

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: -

    var wideImage: UIImage? {
        didSet {
            wideImageView.image = wideImage
        }
    }
}
