import UIKit

class ItemPropsTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var actionButton: MavenButton!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        stylizeActionButton()
        setupCollectionView()
    }

    // MARK: - Public Properties

    var viewModel: ItemPropsTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setupActionButton()
            collectionView.reloadData()
        }
    }

    var impactFeedbackGenerator: MavenImpactFeedbackGeneratorProtocol = MavenImpactFeedBackGenerator()

    // MARK: - Setup Methods

    private func setupCollectionView() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        setupCollectionViewLayout()

        collectionView.registerCell(ofType: ItemPropertyCollectionViewCell.self)
    }

    private func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        collectionView.collectionViewLayout = layout
    }

    private func stylizeActionButton() {
        actionButton.tintColor = .white
        actionButton.setBackgroundColor(.green, for: .normal)
        actionButton.setBackgroundColor(.disabled, for: .disabled)
        actionButton.applyCornerRadius(10)
    }

    private func setupActionButton() {
        setActionButtonImage()
        setActionButtonState()
    }

    private func setActionButtonImage() {
        let normalImage: ImageName = viewModel?.actionButtonImageNormal ?? .plusSmallWhite
        let disabledImage: ImageName = viewModel?.actionButtonImageDisabled ?? .plusSmallGray
        actionButton.setImage(normalImage, for: .normal)
        actionButton.setImage(disabledImage, for: .disabled)
    }

    private func setActionButtonState() {
        switch viewModel?.actionButtonState ?? .enabled {
        case .enabled:
            actionButton.isEnabled = true
            actionButton.isHidden = false
        case .disabled:
            actionButton.isEnabled = false
            actionButton.isHidden = false
        case .hidden:
            actionButton.isHidden = true
        }
    }

    @IBAction func addButtonTapped(_ sender: Any) {
        impactFeedbackGenerator.generate(style: .light)
        viewModel?.addButtonTapped()
    }
}

// MARK: - UICollectionViewDataSource

extension ItemPropsTableViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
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
        cell.viewModel = viewModel?.getItemPropsViewCellViewModel(at: indexPath)
        return cell
    }
}

// MARK: - ItemPropertiesTableViewCellViewModelViewControllerDelegate

extension ItemPropsTableViewCell: ItemPropsTableViewCellViewModelViewControllerDelegate {
    func itemPropsTableViewCellViewModelUpdateAddButtonState(
        _ itemPropertiesTableViewCellViewModel: ItemPropsTableViewCellViewModelProtocol
    ) {
        setActionButtonState()
    }
}
