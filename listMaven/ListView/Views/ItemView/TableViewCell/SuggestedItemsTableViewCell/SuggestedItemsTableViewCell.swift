import UIKit

class SuggestedItemsTableViewCell: UITableViewCell {
    // MARK: - IBOutlets

    @IBOutlet weak var collectionView: UICollectionView!

    // MARK: - Lifecycle Methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
        setupCollectionView()
    }

    // MARK: - Public Properties

    var viewModel: SuggestedItemsTableViewCellViewModelProtocol? {
        didSet {
            collectionView.reloadData()
        }
    }

    // MARK: - Setup Methods

    private func setupCollectionView() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        collectionView.showsHorizontalScrollIndicator = false
        setupCollectionViewLayout()

        collectionView.registerCell(ofType: ItemPropertyCollectionViewCell.self)
    }

    private func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        collectionView.collectionViewLayout = layout
    }
}

// MARK: - UICollectionViewDataSource

extension SuggestedItemsTableViewCell: UICollectionViewDataSource, UICollectionViewDelegate {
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
