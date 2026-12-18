import Quick
import Nimble

@testable import listMaven

class ConfirmCancelOptionsViewModelSpec: QuickSpec {
    override func spec() {
        var subject: ConfirmCancelOptionsViewModel!
        var fakeMavenUtils: FakeMavenUtils!
        
        beforeEach {
            fakeMavenUtils = FakeMavenUtils()
        }
        
        describe("init") {
            let fakeTitleText = "fakeTitleText"
            
            beforeEach {
                subject = ConfirmCancelOptionsViewModel(
                    title: fakeTitleText,
                    subtitle: "fakeSubtitle",
                    confirmButtonTitle: "fakeConfirmButtonTitle")
            }
            
            it("sets the right value for the titleText property") {
                let actual = subject.titleText
                let expected = fakeTitleText
                
                expect(actual) == expected
            }
        }
        
        describe("Public properties") {
            describe("titleColor") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right default value") {
                    let actual = subject.titleColor
                    let expected = MavenColor.labelPrimaryReversed
                    
                    expect(actual) == expected
                }
            }
            
            describe("confirmButtonBackgroundColor") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right default value") {
                    let actual = subject.confirmButtonBackgroundColor
                    let expected = MavenColor.green
                    
                    expect(actual) == expected
                }
            }
            
            describe("confirmButtonHighlightedColor") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right default value") {
                    let actual = subject.confirmButtonHighlightedColor
                    let expected = MavenColor.greenHighlighted
                    
                    expect(actual) == expected
                }
            }
            
            describe("numberOfSections") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right value") {
                    let actual = subject.numberOfSections
                    let expected = 1
                    
                    expect(actual) == expected
                }
            }
            
            describe("showCloseButton") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right boolean") {
                    let actual = subject.showCloseButton
                    
                    expect(actual).to(beFalse())
                }
            }
            
            describe("screenTimeoutMinutes") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right value") {
                    let actual = subject.screenTimeoutMinutes
                    let expected: Double = 1
                    
                    expect(actual) == expected
                }
            }
            
            describe("contentHeight") {
                describe("mavenUtils' getSafeAreaBottomHeight() return value") {
                    context("zero") {
                        var returnedValue: CGFloat!
                        beforeEach {
                            fakeMavenUtils.getSafeAreaBottomHeightStubReturn = 0
                            subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                            
                            subject.mavenUtils = fakeMavenUtils
                            returnedValue = subject.contentHeight
                        }
                        
                        it("calls MavenUtils' getSafeAreaBottomHeight method") {
                            let actual = fakeMavenUtils.getSafeAreaBottomHeightCalled
                            
                            expect(actual).to(beTrue())
                        }
                        
                        it("returns the right value") {
                            let actual = returnedValue
                            let expected: CGFloat = CGFloat(44 + 64 + 64) + 15
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("nonzero") {
                        var returnedValue: CGFloat!
                        beforeEach {
                            fakeMavenUtils.getSafeAreaBottomHeightStubReturn = 77
                            subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                            
                            subject.mavenUtils = fakeMavenUtils
                            returnedValue = subject.contentHeight
                        }
                        
                        it("calls MavenUtils' getSafeAreaBottomHeight method") {
                            let actual = fakeMavenUtils.getSafeAreaBottomHeightCalled
                            
                            expect(actual).to(beTrue())
                        }
                        
                        it("returns the right value") {
                            let actual = returnedValue
                            let expected: CGFloat = CGFloat(44 + 64 + 64) + fakeMavenUtils.getSafeAreaBottomHeightStubReturn!
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("tableViewTopConstraint") {
                beforeEach {
                    subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")
                }
                
                it("returns the right value") {
                    let actual = subject.tableViewTopConstraint
                    let expected = BottomCardModalViewController.TableViewTopConstraint.shrunk
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Public methods") {
            describe("numberOfRowsInSection(_:)") {
                it("returns the right number") {
                    let actual = subject.numberOfRowsInSection(0)
                    let expected = 3
                    
                    expect(actual) == expected
                }
            }

            describe("getCell(at:tableView:)") {
                describe("RowType") {
                    context("subtitle") {
                        let indexPath = IndexPath(row: 0, section: 0)
                        var fakeTableView: UITableView!
                        var returnedCell: UITableViewCell!

                        beforeEach {
                            fakeTableView = UITableView()
                            fakeTableView.registerCell(ofType: LeftJustifiedTextTableViewCell.self)
                            subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")

                            returnedCell = subject.getCell(at: indexPath, tableView: fakeTableView)
                        }

                        it("returns a cell of the right type") {
                            let actual = returnedCell
                            let expected = LeftJustifiedTextTableViewCell.self

                            expect(actual).to(beAnInstanceOf(expected))
                        }

                        it("sets a view model of the right type on the cell") {
                            let actual = (returnedCell as? LeftJustifiedTextTableViewCell)?.viewModel
                            let expected = LeftJustifiedTextTableViewCellViewModel.self

                            expect(actual).to(beAnInstanceOf(expected))
                        }
                    }

                    context("cancelButton") {
                        let indexPath = IndexPath(row: 1, section: 0)
                        var fakeTableView: UITableView!
                        var returnedCell: UITableViewCell!

                        beforeEach {
                            fakeTableView = UITableView()
                            fakeTableView.registerCell(ofType: ActionButtonTableViewCell.self)
                            subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")

                            returnedCell = subject.getCell(at: indexPath, tableView: fakeTableView)
                        }

                        it("returns a cell of the right type") {
                            let actual = returnedCell
                            let expected = ActionButtonTableViewCell.self

                            expect(actual).to(beAnInstanceOf(expected))
                        }

                        it("sets a view model of the right type on the cell") {
                            let actual = (returnedCell as? ActionButtonTableViewCell)?.viewModel
                            let expected = ActionButtonTableViewCellViewModel.self

                            expect(actual).to(beAnInstanceOf(expected))
                        }
                    }

                    context("confirmButton") {
                        let indexPath = IndexPath(row: 2, section: 0)
                        var fakeTableView: UITableView!
                        var returnedCell: UITableViewCell!

                        beforeEach {
                            fakeTableView = UITableView()
                            fakeTableView.registerCell(ofType: ActionButtonTableViewCell.self)
                            subject = ConfirmCancelOptionsViewModel(title: "", subtitle: "", confirmButtonTitle: "")

                            returnedCell = subject.getCell(at: indexPath, tableView: fakeTableView)
                        }

                        it("returns a cell of the right type") {
                            let actual = returnedCell
                            let expected = ActionButtonTableViewCell.self

                            expect(actual).to(beAnInstanceOf(expected))
                        }

                        it("sets a view model of the right type on the cell") {
                            let actual = (returnedCell as? ActionButtonTableViewCell)?.viewModel
                            let expected = ActionButtonTableViewCellViewModel.self

                            expect(actual).to(beAnInstanceOf(expected))
                        }
                    }
                }
            }
        }
    }
}
