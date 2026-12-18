//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AllListsViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: AllListsViewController!
//        var fakeViewModel: FakeAllListsViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenUIImage: FakeMavenUIImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "AllListsView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "AllListsView")
//                as? AllListsViewController
//            
//            fakeViewModel = FakeAllListsViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenUIImage = FakeMavenUIImage()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.mavenUIImage = fakeMavenUIImage
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            
//            subject.loadViewIfNeeded()
//            
//            let window = UIWindow()
//            window.addSubview(subject.view)
//        }
//
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.stubTitleText = "fakeTitleText"
//                fakeViewModel.stubGreetingText = "fakeGreetingText"
//                fakeViewModel.stubUserNameText = "fakeUserName"
//                fakeMavenUIImage.fromFileStubReturn = ImageFactory.fakeImage
//
//                subject.viewDidLoad()
//            }
//            
//            describe("setup") {
//                it("assigns the view model's viewControllerDelegate to the subject") {
//                    let actual = fakeViewModel.viewControllerDelegate
//                    let expected = subject
//                    
//                    expect(actual) === expected
//                }
//                
//                describe("view styling") {
//                    describe("view background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.backgroundPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right background color on the view") {
//                            let actual = subject.view.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("subview setup") {
//                    describe("table view") {
//                        it("sets the right delegate") {
//                            let actual = subject.tableView.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("enables dragInteraction") {
//                            let actual = subject.tableView.dragInteractionEnabled
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right drag delegate") {
//                            let actual = subject.tableView.dragDelegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right drop delegate") {
//                            let actual = subject.tableView.dropDelegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right separatorStyle") {
//                            let actual = subject.tableView.separatorStyle
//                            let expected = UITableViewCell.SeparatorStyle.none
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right background color") {
//                            let actual = subject.tableView.backgroundColor?.cgColor
//                            let expected = UIColor.clear.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("disables the showsVerticalScrollIndicator") {
//                            let actual = subject.tableView.showsVerticalScrollIndicator
//                            
//                            expect(actual).to(beFalse())
//                        }
//                        
//                        it("registers the LeftJustifiedTextTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "LeftJustifiedTextTableViewCell" }
//                            
//                            expect(actual).to(beTrue())
//                        }
//
//                        it("registers the AllListsTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "AllListsTableViewCell" }
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                    
//                    describe("add button") {
//                        describe("image") {
//                            context("normal state") {
//                                it("sets the right image") {
//                                    let actual = subject.addButton.image(for: .normal)?.pngData()
//                                    let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                    
//                                    expect(actual) == expected
//                                }
//                                describe("theme") {
//                                    context("light") {
//                                        beforeEach {
//                                            fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                            fakeMavenTheme.stubIsLight = true
//                                            subject.viewDidLoad()
//                                        }
//                                        it("calls MavenUIImage's fromFile method with the right case") {
//                                            let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
//                                            let expected = MavenUIImage.ImageName.plusOffBlack
//                                            
//                                            expect(actual) == expected
//                                        }
//                                    }
//                                    
//                                    context("dark") {
//                                        beforeEach {
//                                            fakeMavenUIImage.fromFileCapturedImageNamedParam = []
//                                            fakeMavenTheme.stubIsLight = false
//                                            subject.viewDidLoad()
//                                        }
//                                        it("calls MavenUIImage's fromFile method with the right case") {
//                                            let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[0]
//                                            let expected = MavenUIImage.ImageName.plusOffWhite
//                                            
//                                            expect(actual) == expected
//                                        }
//                                    }
//                                }
//                            }
//                            
//                            context("highlighted state") {
//                                it("calls MavenUIImage's fromFile method with the right case") {
//                                    let actual = fakeMavenUIImage.fromFileCapturedImageNamedParam[1]
//                                    let expected = MavenUIImage.ImageName.plusHighlighted
//                                    
//                                    expect(actual) == expected
//                                }
//                                it("sets the right image") {
//                                    let actual = subject.addButton.image(for: .highlighted)?.pngData()
//                                    let expected = fakeMavenUIImage.fromFileStubReturn?.pngData()
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedValue: CGFloat?
//                
//                beforeEach {
//                    fakeViewModel.heightForRowStubReturn = 23456
//                    returnedValue = subject.tableView(subject.tableView, heightForRowAt: fakeIndexPath)
//                }
//                
//                it("calls the view model's heightForRowAt method with the right index path") {
//                    let actual = fakeViewModel.heightForRowCapturedIndexPathParam
//                    let expected = fakeIndexPath
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right value") {
//                    let actual = returnedValue
//                    let expected = fakeViewModel.heightForRowStubReturn
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeAllListsViewModel: AllListsViewModelProtocol {
//    var dataSource: [AllListsRowType] = []
//
//    var inEditMode: Bool = false
//
//    var viewControllerDelegate: AllListsViewModelViewControllerDelegate?
//        
//    var listViewModelDelegate: AllListsViewModelListViewModelDelegate?
//    
//    var delegate: AllListsViewModelDelegate?
//
//    var getRowTypeCapturedIndexPathParam: IndexPath?
//    var getRowTypeStubReturn: AllListsRowType?
//
//    func getRowType(
//        at indexPath: IndexPath
//    ) -> AllListsRowType {
//        getRowTypeCapturedIndexPathParam = indexPath
//        return getRowTypeStubReturn ?? .title(AllListsTitleViewRowFactory.stub())
//    }
//    
//    var heightForRowCapturedIndexPathParam: IndexPath?
//    var heightForRowStubReturn: CGFloat?
//
//    func heightForRow(
//        at indexPath: IndexPath
//    ) -> CGFloat {
//        heightForRowCapturedIndexPathParam = indexPath
//        return heightForRowStubReturn ?? 0
//    }
//
//    var editTrailingSwipeActionTappedCapturedIndexPathParam: IndexPath?
//
//    func editTrailingSwipeActionTapped(at indexPath: IndexPath) {
//        editTrailingSwipeActionTappedCapturedIndexPathParam = indexPath
//    }
//    
//    var removeTrailingSwipeActionTappedCapturedIndexPathParam: IndexPath?
//    var removeTrailingSwipeActionTappedStubCompletion: Bool?
//
//    func removeTrailingSwipeActionTapped(
//        at indexPath: IndexPath,
//        completion: @escaping (Bool) -> Void
//    ) {
//        removeTrailingSwipeActionTappedCapturedIndexPathParam = indexPath
//        completion(removeTrailingSwipeActionTappedStubCompletion ?? false)
//    }
//    
//    func getIndexPathOfList(
//        _ list: List
//    ) -> IndexPath? {
//        return nil
//    }
//    
//    func removeEditStateIfNeeded() -> Bool {
//        return false
//    }
//    
//    func itemCanBeMoved(
//        indexPath: IndexPath
//    ) -> Bool {
//        return false
//    }
//    
//    func itemCanBeMoved(
//        from srcIndexPath: IndexPath,
//        to destIndexPath: IndexPath
//    ) -> Bool {
//        return false
//    }
//    
//    func itemMoved(
//        from srcIndexPath: IndexPath,
//        to destIndexPath: IndexPath
//    ) {
//        return
//    }
//    
//    var viewDidAppearCalled = false
//    
//    func viewDidAppear() {
//        viewDidAppearCalled = true
//    }
//
//    func optionsButtonTapped() { }
//
//    func getAllListsTableViewCellViewModel(
//        at indexPath: IndexPath
//    ) -> AllListsTableViewCellViewModelProtocol? {
//        return nil
//    }
//    
//    func getListViewModel(
//        at indexPath: IndexPath?,
//        newlist: Bool
//    ) -> ListViewModelProtocol? {
//        return nil
//    }
//
//    var getLeftJustifiedTextTableViewCellViewModelCapturedIndexPathParam: IndexPath?
//    var getLeftJustifiedTextTableViewCellViewModelStubReturn: LeftJustifiedTextTableViewCellViewModelProtocol?
//
//    func getLeftJustifiedTextTableViewCellViewModel(
//        at indexPath: IndexPath
//    ) -> LeftJustifiedTextTableViewCellViewModelProtocol? {
//        getLeftJustifiedTextTableViewCellViewModelCapturedIndexPathParam = indexPath
//        return getLeftJustifiedTextTableViewCellViewModelStubReturn
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        addNewListWithName name: String,
//        completion: @escaping (List?, Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModelGetAllListNamesAndIds(
//        _ viewModel: ListViewModelProtocol
//    ) -> [(listName: String, listId: String)]? {
//        return nil
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        shouldMoveListItem listItem: ListItem,
//        fromListWithId srcListId: String,
//        toListWithId destListId: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        shouldRemoveList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModelGetAllItemNames(
//        _ viewModel: ListViewModelProtocol,
//        completion: @escaping ([String]) -> Void
//    ) {
//        return
//    }
//
//    func listViewModelGetApplicableCategories(
//        _ viewModel: ListViewModelProtocol,
//        completion: @escaping ([listMaven.Category]) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        updateList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModelAddListItem(
//        _ viewModel: ListViewModelProtocol,
//        fromProperties props: (name: String, category: listMaven.Category?, notes: String?, quantity: Int?), toList list: List,
//        completion: @escaping (ListItem?, Error?) -> Void) {
//        return
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        removeListItem listItem: ListItem,
//        fromList list: List,
//        completion: @escaping (Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        updateListItem listItem: ListItem,
//        onList list: List,
//        completion: @escaping (ListItem?, Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        moveItemToNewList listName: String,
//        fromListWithId srcListId: String?,
//        listItem: ListItem,
//        completion: @escaping (Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModel(
//        _ viewModel: ListViewModelProtocol,
//        getItemNamesForQuery query: String,
//        completion: @escaping ([String]) -> Void
//    ) {
//        return
//    }
//
//    func listViewModelRemoveHistoryItem(
//        _ viewModel: ListViewModelProtocol,
//        byName item: String,
//        completion: @escaping (Error?) -> Void
//    ) {
//        return
//    }
//    
//    func listViewModelGetRecentItemCount(_ viewModel: ListViewModelProtocol) -> Int {
//        return 0
//    }
//    
//    func listViewModelGetRecentItems(_ viewModel: ListViewModelProtocol, query: String?) -> [RecentItemData] {
//        return []
//    }
//    
//    func listViewModel(_ viewModel: ListViewModelProtocol, addRecentItems: [RecentItemData], toList list: List) { }
//    
//    var customUITableViewDiffableDataSourceCapturedIndexPathParam: IndexPath?
//    var customUITableViewDiffableDataSourceStubReturn: Bool?
//
//    func customUITableViewDiffableDataSource(canEditRowAt indexPath: IndexPath) -> Bool {
//        customUITableViewDiffableDataSourceCapturedIndexPathParam = indexPath
//        return customUITableViewDiffableDataSourceStubReturn ?? false
//    }
//}
//
//class AllListsTitleViewRowFactory {
//    static func stub(
//        title: String = "fakeTitle",
//        inEditMode: Bool = true
//    ) -> AllListsTitleViewRow {
//        AllListsTitleViewRow(title: title, inEditMode: inEditMode)
//    }
//}
