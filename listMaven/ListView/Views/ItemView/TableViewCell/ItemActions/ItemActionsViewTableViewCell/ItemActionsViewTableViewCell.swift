import UIKit

class ItemActionsViewTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var collectionView: UICollectionView!
    @IBOutlet weak var separatorView: UIView!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public Properties

    var viewModel: ItemActionsViewTableViewCellViewModelProtocol? {
        didSet {
            setupSubviews()
        }
    }

    var colors: MavenColorsProtocol = MavenColors()

    // MARK: - Setup Methods

    private func setupSubviews() {
        setupCollectionView()
        setupSeparatorView()
        collectionView.reloadData()
    }

    private func setupCollectionView() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        setupCollectionViewLayout()

        collectionView.registerCell(ofType: ItemActionsViewActionCollectionViewCell.self)
    }

    private func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        collectionView.collectionViewLayout = layout
    }

    private func setupSeparatorView() {
        separatorView.backgroundColor = colors.get(.disabled)
    }
}

// MARK: - UICollectionViewDataSource

extension ItemActionsViewTableViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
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
        let cell: ItemActionsViewActionCollectionViewCell = collectionView.dequeueTypedCell(at: indexPath)
        cell.viewModel = viewModel?.getItemViewOptionCellViewModel(at: indexPath)
        return cell
    }
}
