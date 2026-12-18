import UIKit

class ListItemTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var checkmarkButton: UIButton!
    @IBOutlet weak var itemNameLabel: UILabel!
    @IBOutlet weak var noteLabel: UILabel!
    @IBOutlet weak var noteImageView: UIImageView!
    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var noteBackgroundViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var collectionViewHeightConstraint: NSLayoutConstraint!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
    }

    override func setSelected(
        _ selected: Bool,
        animated: Bool
    ) {
        super.setSelected(selected, animated: animated)
        backgroundColor = selected ? colors.get(.highlightedPrimary) : .clear
    }

    // MARK: - Public Properties

    var viewModel: ListItemViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            stylizeCell()
            setCellUI()
        }
    }

    var mavenImage: MavenImageProtocol = MavenImage()

    var colors: MavenColorsProtocol = MavenColors()

    var impactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol = MavenImpactFeedBackGenerator()

    // MARK: - Private functions

    private func stylizeCell() {
        backgroundColor = .clear
    }

    private func setCellUI() {
        setupCheckmarkButton()
        setupItemNameLabel()
        setupNoteLabel()
        toggleCollectionViewVisibility()
        collectionView.reloadData()
    }

    private func setupCheckmarkButton() {
        guard
            let imageName = viewModel?.checkmarkButtonImageName,
            let image = mavenImage.get(imageName)
        else {
            return
        }

        checkmarkButton.setImage(image, for: .normal)
    }

    private func setupItemNameLabel() {
        itemNameLabel.attributedText = viewModel?.listItemNameText
        let colorName = viewModel?.listItemNameTextColor ?? .labelPrimary
        itemNameLabel.textColor = colors.get(colorName)
    }

    private func setupNoteLabel() {
        if viewModel?.hideNotesLabel ?? false {
            noteBackgroundViewHeightConstraint.constant = 0
            noteLabel.isHidden = true
            noteImageView.isHidden = true
        } else {
            noteBackgroundViewHeightConstraint.constant = 20
            noteLabel.isHidden = false
            noteLabel.text = viewModel?.noteText
            noteLabel.font = MavenFonts.latoMedium.withSize(14)
            let colorName = viewModel?.noteTextColor ?? .labelSecondary
            noteLabel.textColor = colors.get(colorName)

            noteImageView.isHidden = false
            if let imageName = viewModel?.noteImageName {
                noteImageView.image = mavenImage.get(imageName)
            }
        }
    }

    private func toggleCollectionViewVisibility() {
        if viewModel?.hidePropertiesCollectionView ?? true {
            collectionViewHeightConstraint.constant = 0
            collectionView.isHidden = true
            return
        }

        collectionViewHeightConstraint.constant = 50
        collectionView.isHidden = false
    }

    private func setupCollectionView() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        collectionView.isUserInteractionEnabled = false
        setupCollectionViewLayout()

        collectionView.registerCell(ofType: ItemPropertyCollectionViewCell.self)
    }

    private func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        collectionView.collectionViewLayout = layout
    }

    // MARK: - Callbacks

    @IBAction func checkmarkButtonTapped(_ sender: Any) {
        impactFeedbackGenerator.generate(style: .light)
        viewModel?.checkedCircleButtonTapped()
    }
}

// MARK: - UICollectionViewDataSource

extension ListItemTableViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(
        _ collectionView: UICollectionView,
        numberOfItemsInSection section: Int
    ) -> Int {
        viewModel?.numberOfItemsInSection(section) ?? 0
    }

    func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        let cell: ItemPropertyCollectionViewCell = collectionView.dequeueTypedCell(at: indexPath)
        cell.viewModel = viewModel?.getItemPropertiesViewCellViewModel(at: indexPath)
        return cell
    }
}

// MARK: - ListItemViewModelViewControllerDelegate

extension ListItemTableViewCell: ListItemViewModelViewControllerDelegate {
    func listItemViewModel(
        _ listItemViewModel: ListItemViewModelProtocol,
        updateCheckmarkImage imageName: ImageName
    ) {
        guard let image = mavenImage.get(imageName) else {
            return
        }

        checkmarkButton.setImage(image, for: .normal)
    }
}
