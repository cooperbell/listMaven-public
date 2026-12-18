import Quick
import Nimble

@testable import listMaven

class RecentItemTableViewCellViewModelSpec: QuickSpec {
    override func spec() {
        var subject: RecentItemTableViewCellViewModel!
        var fakeDelegate: FakeRecentItemTableViewCellViewModelDelegate!
        
        beforeEach {
            fakeDelegate = FakeRecentItemTableViewCellViewModelDelegate()
        }
        
        describe("init") {
            let fakeTitle = NSAttributedString(string: "fakeTitle")
            let fakeMaskedCorners = MaskedCorners.all
            beforeEach {
                subject = RecentItemTableViewCellViewModel(
                    cellId: 0,
                    title: fakeTitle,
                    selected: false,
                    maskedCorners: fakeMaskedCorners,
                    delegate: fakeDelegate)
            }
            
            it("sets the right value for titleText") {
                let actual = subject.titleText
                let expected = fakeTitle
                
                expect(actual) == expected
            }
            
            it("sets the right value for maskedCorners") {
                let actual = subject.maskedCorners
                let expected = fakeMaskedCorners
                
                expect(actual) == expected
            }
            
            it("assigns the given delegate to the delegate property") {
                let actual = subject.delegate
                let expected = fakeDelegate
                
                expect(actual) === expected
            }
        }
        
        describe("Public properties") {
            describe("fillRadioButton") {
                let fakeSelected = false
                beforeEach {
                    subject = RecentItemTableViewCellViewModel(
                        cellId: 0,
                        title: NSAttributedString(string: ""),
                        selected: fakeSelected,
                        maskedCorners: .all,
                        delegate: nil)
                }
                
                it("returns the right boolean") {
                    let actual = subject.fillRadioButton
                    let expected = fakeSelected
                    
                    expect(actual) == expected
                }
            }
            
            describe("hideSeparator") {
                describe("maskedCorners value") {
                    context("top") {
                        let fakeMaskedCorners = MaskedCorners.top
                        beforeEach {
                            subject = RecentItemTableViewCellViewModel(
                                cellId: 0,
                                title: NSAttributedString(string: ""),
                                selected: false,
                                maskedCorners: fakeMaskedCorners,
                                delegate: nil)
                        }
                        
                        it("returns the right boolean") {
                            let actual = subject.hideSeparator
                            
                            expect(actual).to(beTrue())
                        }
                    }
                    
                    context("all") {
                        let fakeMaskedCorners = MaskedCorners.all
                        beforeEach {
                            subject = RecentItemTableViewCellViewModel(
                                cellId: 0,
                                title: NSAttributedString(string: ""),
                                selected: false,
                                maskedCorners: fakeMaskedCorners,
                                delegate: nil)
                        }
                        
                        it("returns the right boolean") {
                            let actual = subject.hideSeparator
                            
                            expect(actual).to(beTrue())
                        }
                    }
                    
                    context("bottom") {
                        let fakeMaskedCorners = MaskedCorners.bottom
                        beforeEach {
                            subject = RecentItemTableViewCellViewModel(
                                cellId: 0,
                                title: NSAttributedString(string: ""),
                                selected: false,
                                maskedCorners: fakeMaskedCorners,
                                delegate: nil)
                        }
                        
                        it("returns the right boolean") {
                            let actual = subject.hideSeparator
                            
                            expect(actual).to(beFalse())
                        }
                    }
                    
                    context("nil") {
                        beforeEach {
                            subject = RecentItemTableViewCellViewModel(
                                cellId: 0,
                                title: NSAttributedString(string: ""),
                                selected: false,
                                maskedCorners: nil,
                                delegate: nil)
                        }
                        
                        it("returns the right boolean") {
                            let actual = subject.hideSeparator
                            
                            expect(actual).to(beFalse())
                        }
                    }
                }
            }
        }
        
        describe("Public Methods") {
            describe("removeButtonTapped()") {
                let fakeCellId = 1234
                beforeEach {
                    subject = RecentItemTableViewCellViewModel(
                        cellId: fakeCellId,
                        title: NSAttributedString(string: ""),
                        selected: false,
                        maskedCorners: nil,
                        delegate: fakeDelegate)
                    
                    subject.removeButtonTapped()
                }
                
                it("calls the delegate's removeButtonTapped method with the right cellId") {
                    let actual = fakeDelegate.removeButtonTappedCapturedCellId
                    let expected = fakeCellId
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeRecentItemTableViewCellViewModelDelegate: RecentItemTableViewCellViewModelDelegate {
    var removeButtonTappedCapturedCellId: Int?

    func recentItemTableViewCellViewModelRemoveButtonTapped(
        _ recentItemTableViewCellViewModel: RecentItemTableViewCellViewModelProtocol,
        withId cellId: Int
    ) {
        removeButtonTappedCapturedCellId = cellId
    }
}
