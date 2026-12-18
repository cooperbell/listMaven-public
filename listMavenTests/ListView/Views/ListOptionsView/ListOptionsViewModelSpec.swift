//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListOptionsViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ListOptionsViewModelProtocol!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeViewControllerDelegate: FakeListOptionsViewModelViewControllerDelegate!
//        var fakeMavenTheme: FakeMavenTheme!
//
//        beforeEach {
//            fakeMavenImage = FakeMavenImage()
//            fakeViewControllerDelegate = FakeListOptionsViewModelViewControllerDelegate()
//            fakeMavenTheme = FakeMavenTheme()
//        }
//
//        describe("init") {
//            describe("data source setup") {
//                describe("theme") {
//                    context("light") {
//                        let fakeCategorySortStyle = List.CategorySortStyle.aToz
//                        let fakeItemSortStyle = List.ItemSortStyle.alphabetical
//                        beforeEach {
//                            fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                            fakeMavenTheme.stubIsLight = true
//
//                            subject = ListOptionsViewModel(
//                                categorySortStyle: fakeCategorySortStyle,
//                                itemSortStyle: fakeItemSortStyle)
//
//                            subject.theme = fakeMavenTheme
//                        }
//
//                        describe("collection view datasource") {
//                            it("creates the right collection view data source") {
//                                let actual = subject.collectionViewDataSource
//                                let expected =
//                                    [
//                                        ListOptionData(
//                                            option: .details,
//                                            imageNormal: .info,
//                                            imageHighlighted: .infoHighlighted,
//                                            style: .default),
//
//                                        ListOptionData(
//                                            option: .rename,
//                                            imageNormal: .pen,
//                                            imageHighlighted: .penHighlighted,
//                                            style: .default),
//
//                                        ListOptionData(
//                                            option: .remove,
//                                            imageNormal: .trash,
//                                            imageHighlighted: .trashHighlighted,
//                                            style: .destructive)
//                                    ]
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        it("creates the right table view data source") {
//                            let actual = subject.tableViewDataSource
//                            let expected =
//                                [
//                                    ListOptionData(
//                                        option: .send,
//                                        imageNormal: .send,
//                                        subtitle: "BETA",
//                                        actionButtonImage: .questionMarkBlueGray,
//                                        actionButtonImageHighlighted: .questionMarkHighlighted),
//
//                                    ListOptionData(
//                                        option: .categorySorting,
//                                        imageNormal: .categorySorting,
//                                        subtitle: fakeCategorySortStyle.toString),
//
//                                    ListOptionData(
//                                        option: .configureItemSortOrder,
//                                        imageNormal: .itemSorting,
//                                        subtitle: fakeItemSortStyle.toString)
//                                ]
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("dark") {
//                        let fakeCategorySortStyle = List.CategorySortStyle.aToz
//                        let fakeItemSortStyle = List.ItemSortStyle.alphabetical
//                        beforeEach {
//                            fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                            fakeMavenTheme.stubIsLight = false
//
//                            subject = ListOptionsViewModel(
//                                categorySortStyle: fakeCategorySortStyle,
//                                itemSortStyle: fakeItemSortStyle)
//
//                            subject.theme = fakeMavenTheme
//                        }
//
//                        describe("collection view datasource") {
//                            it("creates the right collection view data source") {
//                                let actual = subject.collectionViewDataSource
//                                let expected =
//                                    [
//                                        ListOptionData(
//                                            option: .details,
//                                            imageNormal: .infoDark,
//                                            imageHighlighted: .infoHighlighted,
//                                            style: .default),
//
//                                        ListOptionData(
//                                            option: .rename,
//                                            imageNormal: .penDark,
//                                            imageHighlighted: .penHighlighted,
//                                            style: .default),
//
//                                        ListOptionData(
//                                            option: .remove,
//                                            imageNormal: .trash,
//                                            imageHighlighted: .trashHighlighted,
//                                            style: .destructive)
//                                    ]
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        it("creates the right table view data source") {
//                            let actual = subject.tableViewDataSource
//                            let expected =
//                                [
//                                    ListOptionData(
//                                        option: .send,
//                                        imageNormal: .sendDark,
//                                        subtitle: "BETA",
//                                        actionButtonImage: .questionMarkBlueGray,
//                                        actionButtonImageHighlighted: .questionMarkHighlighted),
//
//                                    ListOptionData(
//                                        option: .categorySorting,
//                                        imageNormal: .categorySortingDark,
//                                        subtitle: fakeCategorySortStyle.toString),
//
//                                    ListOptionData(
//                                        option: .configureItemSortOrder,
//                                        imageNormal: .itemSortingDark,
//                                        subtitle: fakeItemSortStyle.toString)
//                                ]
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//
//        describe("public properties") {
//            describe("tableViewCellHeight") {
//                beforeEach {
//                    subject = ListOptionsViewModel(categorySortStyle: .aToz, itemSortStyle: .custom)
//                }
//
//                it("returns the right value") {
//                    let actual = subject.tableViewCellHeight
//                    let expected: CGFloat = 46
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        describe("Public methods") {
//            describe("rowSelected(at:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject = ListOptionsViewModel(categorySortStyle: .aToz, itemSortStyle: .custom)
//                    subject.viewControllerDelegate = fakeViewControllerDelegate
//
//                    subject.rowSelected(at: fakeIndexPath)
//                }
//
//                it("calls the viewControllerDelegate's optionSelected method with the right option") {
//                    let actual = fakeViewControllerDelegate?.optionSelectedCapturedOptionParam
//                    let expected = subject.tableViewDataSource[fakeIndexPath.row].option
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getListOptionsViewCellViewModel(at:)") {
//                let indexPath = IndexPath(row: 0, section: 0)
//                var returnedViewModel: ListOptionViewCellViewModelProtocol!
//                beforeEach {
//                    subject = ListOptionsViewModel(categorySortStyle: .aToz, itemSortStyle: .custom)
//                    returnedViewModel = subject.getListOptionsViewCellViewModel(at: indexPath)
//                }
//
//                it("sets the right style on the returned view model") {
//                    let actual = returnedViewModel.optionStyle
//                    let expected = subject.collectionViewDataSource[indexPath.row].style
//
//                    expect(actual) == expected
//                }
//
//                it("sets the right option name on the returned view model") {
//                    let actual = returnedViewModel.optionText
//                    let expected = subject.collectionViewDataSource[indexPath.row].title
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getListOptionTableViewCellViewModel(at:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                var returnedViewModel: ListOptionViewCellViewModelProtocol!
//                beforeEach {
//                    subject = ListOptionsViewModel(categorySortStyle: .aToz, itemSortStyle: .custom)
//                    returnedViewModel = subject.getListOptionTableViewCellViewModel(at: fakeIndexPath)
//                }
//
//                it("sets the right style on the returned view model") {
//                    let actual = returnedViewModel.optionStyle
//                    let expected = subject.tableViewDataSource[fakeIndexPath.row].style
//
//                    expect(actual) == expected
//                }
//
//                it("sets the right option name on the returned view model") {
//                    let actual = returnedViewModel.optionText
//                    let expected = subject.tableViewDataSource[fakeIndexPath.row].title
//
//                    expect(actual) == expected
//                }
//            }
//        }
//
//        describe("Enum") {
//            describe("ListOption") {
//                describe("rawValue") {
//                    context("details") {
//                        it("returns the right string") {
//                            let actual = ListOption.details.rawValue
//                            let expected = "Details"
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("rename") {
//                        it("returns the right string") {
//                            let actual = ListOption.rename.rawValue
//                            let expected = "Rename"
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("remove") {
//                        it("returns the right string") {
//                            let actual = ListOption.remove.rawValue
//                            let expected = "Remove"
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("send") {
//                        it("returns the right string") {
//                            let actual = ListOption.send.rawValue
//                            let expected = "Send via listMaven"
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("configureItemSortOrder") {
//                        it("returns the right string") {
//                            let actual = ListOption.configureItemSortOrder.rawValue
//                            let expected = "Item Sorting"
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("categorySorting") {
//                        it("returns the right string") {
//                            let actual = ListOption.categorySorting.rawValue
//                            let expected = "Category Sorting"
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeListOptionsViewModelViewControllerDelegate: ListOptionsViewModelViewControllerDelegate {
//
//    var optionSelectedCapturedOptionParam: ListOption?
//
//    func listOptionsViewModel(
//        _ listOptionsViewModel: ListOptionsViewModelProtocol,
//        optionSelected option: ListOption
//    ) {
//        optionSelectedCapturedOptionParam = option
//    }
//}
