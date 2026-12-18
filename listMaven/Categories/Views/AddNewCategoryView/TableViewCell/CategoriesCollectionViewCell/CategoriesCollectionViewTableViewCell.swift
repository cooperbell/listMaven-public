import UIKit

class CategoriesCollectionViewTableViewCell: UITableViewCell {
    // MARK: - Outlets

    @IBOutlet weak var collectionView: UICollectionView!

    // MARK: - Lifecycle methods

    override func awakeFromNib() {
        super.awakeFromNib()
        selectionStyle = .none
    }

    // MARK: - Public properties

    var viewModel: CategoriesCollectionViewTableViewCellViewModelProtocol? {
        didSet {
            viewModel?.viewControllerDelegate = self
            setup()
            if let selectedIndexPath = viewModel?.selectedIndexPath {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                    self.collectionView.scrollToItem(
                        at: selectedIndexPath,
                        at: .centeredHorizontally,
                        animated: true)
                }
            }
        }
    }

    // MARK: - Setup methods

    private func setup() {
        setupCollectionView()
    }

    private func setupCollectionView() {
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = .clear
        collectionView.isScrollEnabled = true
        setupCollectionViewLayout()

        collectionView.registerCell(ofType: CategoryCollectionViewCell.self)
    }

    private func setupCollectionViewLayout() {
        let layout = UICollectionViewFlowLayout()
        layout.itemSize = CGSize(width: 70, height: 95)
        layout.minimumInteritemSpacing = 0
        layout.minimumLineSpacing = 0
        layout.scrollDirection = .horizontal
        collectionView.collectionViewLayout = layout
    }
}

// MARK: - UICollectionViewDataSource

extension CategoriesCollectionViewTableViewCell: UICollectionViewDataSource {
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
        viewModel?.cellForItemAt(indexPath, collectionView: collectionView) ?? UICollectionViewCell()
    }
}

// MARK: - UICollectionViewDelegate

extension CategoriesCollectionViewTableViewCell: UICollectionViewDelegate {
    func collectionView(
        _ collectionView: UICollectionView,
        didSelectItemAt indexPath: IndexPath
    ) {
        viewModel?.itemSelected(at: indexPath)
    }
}

// MARK: - CategoriesCollectionViewControllerDelegate

extension CategoriesCollectionViewTableViewCell: CategoriesCollectionViewControllerDelegate {
    func reloadCollectionView() {
        collectionView.reloadData()
    }

    func scrollToRowAt(_ indexPath: IndexPath) {
        collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
}
