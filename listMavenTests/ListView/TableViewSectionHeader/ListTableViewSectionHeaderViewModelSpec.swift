//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListTableViewSectionHeaderViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ListTableViewSectionHeaderViewModel!
//        var fakeDelegate: FakeListTableViewSectionHeaderViewModelDelegate!
//
//        beforeEach {
//            fakeDelegate = FakeListTableViewSectionHeaderViewModelDelegate()
//        }
//
//        describe("Init") {
//            let fakeTitleText = "fakeTitleText"
//            let fakeLeftButtonTitle = "fakeLeftButtonTitle"
//            let fakeRightButtonTitle = "fakeRightButtonTitle"
//            let fakeShowOptionsButton = false
//            beforeEach {
//                subject = ListTableViewSectionHeaderViewModel(
//                    identifier: 1,
//                    titleText: fakeTitleText,
//                    imageName: .testImage,
//                    collapsed: false,
//                    showOptionsButton: fakeShowOptionsButton)
//            }
//
//            it("sets the titleText property correctly") {
//                let actual = subject.titleText
//                let expected = fakeTitleText
//                expect(actual) == expected
//            }
//
//            it("sets the showAddButton property correctly") {
//                let actual = subject.showOptionsButton
//                let expected = fakeShowOptionsButton
//
//                expect(actual) == expected
//            }
//        }
//
//        describe("Public properties") {
//            describe("categoryImageName") {
//                let fakeImageName = MavenUIImage.ImageName.testImage
//
//                beforeEach {
//                    subject = ListTableViewSectionHeaderViewModel(
//                        identifier: 1,
//                        titleText: "",
//                        imageName: fakeImageName,
//                        collapsed: false)
//                }
//
//                it("returns the right ImageName value") {
//                    let actual = subject.categoryImageName
//                    let expected = fakeImageName
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("collapseArrowImageName") {
//                describe("collapsed property value") {
//                    context("true") {
//                        beforeEach {
//                            subject = ListTableViewSectionHeaderViewModel(
//                                identifier: 1,
//                                titleText: "",
//                                imageName: .testImage,
//                                collapsed: true,
//                                maskTopCorners: true)
//                        }
//
//                        it("returns the right ImageName") {
//                            let actual = subject.collapseArrowImageName
//                            let expected = MavenUIImage.ImageName.arrowRightBlueGray
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("false") {
//                        beforeEach {
//                            subject = ListTableViewSectionHeaderViewModel(
//                                identifier: 1,
//                                titleText: "",
//                                imageName: .testImage,
//                                collapsed: false,
//                                maskTopCorners: true)
//                        }
//
//                        it("returns the right ImageName") {
//                            let actual = subject.collapseArrowImageName
//                            let expected = MavenUIImage.ImageName.downArrowBlueGray
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//
//            describe("maskedCorners") {
//                context("true") {
//                    beforeEach {
//                        subject = ListTableViewSectionHeaderViewModel(
//                            identifier: 1,
//                            titleText: "",
//                            imageName: .testImage,
//                            collapsed: false,
//                            maskTopCorners: true)
//                    }
//
//                    it("returns the right value") {
//                        let actual = subject.maskedCorners
//                        let expected = MaskedCorners.top
//
//                        expect(actual) == expected
//                    }
//                }
//
//                context("false") {
//                    beforeEach {
//                        subject = ListTableViewSectionHeaderViewModel(
//                            identifier: 1,
//                            titleText: "",
//                            imageName: .testImage,
//                            collapsed: false,
//                            maskTopCorners: false)
//                    }
//
//                    it("returns the right value") {
//                        let actual = subject.maskedCorners
//                        let expected = MaskedCorners.all
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//
//        describe("Public methods") {
//            describe("gestureViewTapped()") {
//                let fakeIdentifier = 34
//                beforeEach {
//                    subject = ListTableViewSectionHeaderViewModel(
//                        identifier: fakeIdentifier,
//                        titleText: "",
//                        imageName: .testImage,
//                        collapsed: false,
//                        maskTopCorners: true,
//                        delegate: fakeDelegate)
//
//                    subject.gestureViewTapped()
//                }
//
//                it("calls the delegate's collapseButtonTapped() method with the right id") {
//                    let actual = fakeDelegate.collapseButtonTappedCapturedIdParam
//                    let expected = fakeIdentifier
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("optionsButtonTapped()") {
//                let fakeIdentifier = 234567
//
//                beforeEach {
//                    subject = ListTableViewSectionHeaderViewModel(
//                        identifier: fakeIdentifier,
//                        titleText: "",
//                        imageName: .testImage,
//                        collapsed: false,
//                        maskTopCorners: true,
//                        showOptionsButton: true,
//                        delegate: fakeDelegate)
//
//                    subject.optionsButtonTapped()
//                }
//
//                it("calls the delegate's addButtonTapped() method with the right identifier") {
//                    let actual = fakeDelegate.addButtonTappedCapturedIdParam
//                    let expected = fakeIdentifier
//
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeListTableViewSectionHeaderViewModelDelegate: ListTableViewSectionHeaderViewModelDelegate {
//    func listTableViewSectionHeaderViewModel(
//        _ listTableViewSectionHeaderViewModel: listMaven.ListTableViewSectionHeaderViewModelProtocol,
//        id: Int,
//        optionSelected: listMaven.SectionOption
//    ) {}
//
//    var collapseButtonTappedCapturedIdParam: Int?
//
//    func listTableViewSectionHeaderViewModelCollapseButtonTapped(
//        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
//        id: Int
//    ) {
//        collapseButtonTappedCapturedIdParam = id
//    }
//
//    var addButtonTappedCapturedIdParam: Int?
//
//    func listTableViewSectionHeaderViewModelOptionsButtonTapped(
//        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol,
//        id: Int
//    ) {
//        addButtonTappedCapturedIdParam = id
//    }
//
//    var longPressedCalled = false
//
//    func listTableViewSectionHeaderViewModelLongPressed(
//        _ listTableViewSectionHeaderViewModel: ListTableViewSectionHeaderViewModelProtocol
//    ) {
//        longPressedCalled = true
//    }
//}
