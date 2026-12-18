//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AllListsTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: AllListsTableViewCellViewModel!
//        var fakeDelegate: FakeAllListsTableViewCellViewModelDelegate!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeList: List!
//
//        beforeEach {
//            fakeDelegate = FakeAllListsTableViewCellViewModelDelegate()
//            fakeList = ListFactory.stubList()
//            fakeMavenImage = FakeMavenImage()
//        }
//
//        describe("Public properties") {
//            describe("listNameText") {
//                context("list name non-nil") {
//                    beforeEach {
//                        subject = AllListsTableViewCellViewModel(
//                            list: fakeList,
//                            editStateActive: false)
//                    }
//
//                    it("returns the right value") {
//                        let actual = subject.listNameText
//                        let expected = fakeList.name
//
//                        expect(actual) == expected
//                    }
//                }
//
//                context("list name nil") {
//                    beforeEach {
//                        fakeList.name = nil
//                        subject = AllListsTableViewCellViewModel(
//                            list: fakeList,
//                            editStateActive: false)
//                    }
//
//                    it("returns the right default value") {
//                        let actual = subject.listNameText
//                        let expected = "List"
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//
//            describe("itemCountText") {
//                let fakeItems = [ListItemFactory.stubListItem(), ListItemFactory.stubListItem()]
//                beforeEach {
//                    fakeList.items = fakeItems
//                    subject = AllListsTableViewCellViewModel(
//                        list: fakeList,
//                        editStateActive: false)
//                }
//
//                it("returns the right text") {
//                    let actual = subject.itemCountText
//                    let expected = "\(fakeItems.count) items"
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("progressBarValue") {
//                context("list items non-nil") {
//                    let fakeItems =
//                        [
//                            ListItemFactory.stubListItem(checked: true),
//                            ListItemFactory.stubListItem(checked: false)
//                        ]
//                    beforeEach {
//                        fakeList.items = fakeItems
//                        subject = AllListsTableViewCellViewModel(
//                            list: fakeList,
//                            editStateActive: false)
//                    }
//
//                    it("returns the right value") {
//                        let actual = subject.progressBarValue
//                        let expected: Float = 0.5
//
//                        expect(actual) == expected
//                    }
//                }
//
//                context("list items nil") {
//                    beforeEach {
//                        fakeList.items = nil
//                        subject = AllListsTableViewCellViewModel(
//                            list: fakeList,
//                            editStateActive: false)
//                    }
//
//                    it("defaults to 0") {
//                        let actual = subject.progressBarValue
//                        let expected: Float = 0.0
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//
//            describe("removeButtonImage") {
//                var returnedImage: UIImage!
//
//                beforeEach {
//                    subject = AllListsTableViewCellViewModel(
//                        list: fakeList,
//                        editStateActive: true)
//                    subject.mavenImage = fakeMavenImage
//                    fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//
//                    returnedImage = subject.removeButtonImage
//                }
//
//                it("calls MavenImage's fromFile method with the right case") {
//                    let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                    let expected = ImageName.trash
//
//                    expect(actual) == expected
//                }
//
//                it("returns the right image") {
//                    let actual = returnedImage?.pngData()
//                    let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("hideRemoveButton") {
//                var fakeEditState: Bool!
//                beforeEach {
//                    fakeEditState = true
//                    subject = AllListsTableViewCellViewModel(
//                        list: fakeList,
//                        editStateActive: fakeEditState)
//                }
//
//                it("returns the right value") {
//                    let actual = subject.hideRemoveButton
//
//                    expect(actual) == !fakeEditState
//                }
//            }
//        }
//
//        describe("public methods") {
//            describe("removeButtonPressed()") {
//                beforeEach {
//                    subject = AllListsTableViewCellViewModel(
//                        list: fakeList,
//                        editStateActive: false)
//                    subject.delegate = fakeDelegate
//
//                    subject.removeButtonPressed()
//                }
//
//                it("calls the delegate's removeButtonPressedWithListId method with the right listId") {
//                    let actual = fakeDelegate.removeButtonPressedWithListIdCapturedListIdParam
//                    let expected = fakeList.uuid
//
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeAllListsTableViewCellViewModelDelegate: AllListsTableViewCellViewModelDelegate {
//    var removeButtonPressedWithListIdCapturedListIdParam: String?
//
//    func allListsTableViewCellViewModel(
//        _ allListsTableViewCellViewModel: AllListsTableViewCellViewModelProtocol,
//        removeButtonPressedWithListId listId: String?
//    ) {
//        removeButtonPressedWithListIdCapturedListIdParam = listId
//    }
//}
