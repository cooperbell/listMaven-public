import Quick
import Nimble

@testable import listMaven

class MoreViewControllerSpec: QuickSpec {
    override func spec() {
        var subject: MoreViewController!
        var fakeViewModel: FakeMoreViewModel!
        var fakeControllerPresenter: FakeControllerPresenter!
        var fakeMavenImage: FakeMavenImage!
        var fakeMavenTheme: FakeMavenTheme!
        var fakeMavenColors: FakeMavenColors!
        
        beforeEach {
            let storyboard = UIStoryboard(
                name: "MoreView",
                bundle: nil)
            
            subject = storyboard.instantiateViewController(
                withIdentifier: "MoreView")
                as? MoreViewController
            
            fakeViewModel = FakeMoreViewModel()
            fakeControllerPresenter = FakeControllerPresenter()
            fakeMavenImage = FakeMavenImage()
            fakeMavenTheme = FakeMavenTheme()
            fakeMavenColors = FakeMavenColors()
            
            subject.viewModel = fakeViewModel
            subject.controllerPresenter = fakeControllerPresenter
            subject.MavenImage = fakeMavenImage
            subject.theme = fakeMavenTheme
            subject.colors = fakeMavenColors
                        
            subject.loadViewIfNeeded()
        }
        
        describe("viewDidLoad") {
            describe("setup") {
                beforeEach {
                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                    subject.viewDidLoad()
                }
                
                it("assigns the view model's viewControllerDelegate to the subject") {
                    let actual = fakeViewModel.viewControllerDelegate
                    let expected = subject
                    
                    expect(actual) === expected
                }
                
                it("sets the definesPresentationContext var to true") {
                    let actual = subject.definesPresentationContext
                    
                    expect(actual).to(beTrue())
                }
                
                describe("view styling") {
                    describe("view background color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[0]
                            let expected = MavenColor.backgroundPrimary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right background color on the view") {
                            let actual = subject.view.backgroundColor?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("versionLabel textColor") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[1]
                            let expected = MavenColor.labelSecondary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.versionLabel.textColor?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("companyNameLabel textColor") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[2]
                            let expected = MavenColor.labelSecondary
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.companyNameLabel.textColor?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                describe("subview setup") {
                    it("sets the right text on the versionLabel") {
                        let actual = subject.versionLabel.text
                        let expected = fakeViewModel.versionString
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right text on the companyNameLabel") {
                        let actual = subject.companyNameLabel.text
                        let expected = fakeViewModel.companyNameString
                        
                        expect(actual) == expected
                    }
                    
                    describe("table view setup") {
                        it("sets the right dataSource") {
                            let actual = subject.tableView.dataSource
                            let expected = subject
                            
                            expect(actual) === expected
                        }
                        
                        it("sets the right delegate") {
                            let actual = subject.tableView.delegate
                            let expected = subject
                            
                            expect(actual) === expected
                        }

                        it("sets the right boolean on isScrollEnabled") {
                            let actual = subject.tableView.isScrollEnabled
                            
                            expect(actual).to(beFalse())
                        }
                        
                        it("sets the right separatorStyle") {
                            let actual = subject.tableView.separatorStyle
                            let expected = UITableViewCell.SeparatorStyle.none
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right background color") {
                            let actual = subject.tableView.backgroundColor?.cgColor
                            let expected = UIColor.clear.cgColor
                            
                            expect(actual) == expected
                        }
                        
                        it("registers the LeftJustifiedTextTableViewCell nib") {
                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
                            let actual = registeredNibs?.contains { $0.key == "LeftJustifiedTextTableViewCell" }
                            
                            expect(actual).to(beTrue())
                        }
                    }
                    
                    describe("logoImageView") {
                        describe("theme") {
                            beforeEach {
                                fakemavenImage.fromFileCapturedImageNamedParam = []
                                fakemavenImage.fromFileStubReturn = ImageFactory.fakeImage
                            }
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.stubIsLight = true
                                    subject.viewDidLoad()
                                }
                                
                                it("calls MavenImage's fromFile method with the right case") {
                                    let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                                    let expected = MavenImage.ImageName3.fullLogoBlack
                                    
                                    expect(actual) == expected
                                }
                                it("sets the right image") {
                                    let actual = subject.logoImageView.image?.pngData()
                                    let expected = fakemavenImage.fromFileStubReturn?.pngData()
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.stubIsLight = false
                                    subject.viewDidLoad()
                                }
                                
                                it("calls MavenImage's fromFile method with the right case") {
                                    let actual = fakemavenImage.fromFileCapturedImageNamedParam[0]
                                    let expected = MavenImage.ImageName3.fullLogoDark
                                    
                                    expect(actual) == expected
                                }
                                it("sets the right image") {
                                    let actual = subject.logoImageView.image?.pngData()
                                    let expected = fakemavenImage.fromFileStubReturn?.pngData()
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                }
            }
        }
        
        describe("UITableViewDataSource") {
            describe("tableView(_:numberOfRowsInSection:)") {
                var returnedValue: Int?
            
                beforeEach {
                    fakeViewModel.numberOfRowsStubReturn = 4
                    returnedValue = subject.tableView(subject.tableView, numberOfRowsInSection: 0)
                }
                
                it("calls the view model's numberOfRows method with the right int param") {
                    let actual = fakeViewModel.numberOfRowsCapturedSectionParam
                    let expected = 0
                    
                    expect(actual) == expected
                }
                
                it("returns the right number") {
                    let actual = returnedValue
                    let expected = fakeViewModel.numberOfRowsStubReturn
                    
                    expect(actual) == expected
                }
            }
            
            // TODO: Why is this crashing?
//            describe("tableView(_:cellForRowAt:)") {
//                var returnedTableViewCell: UITableViewCell!
//                var fakeLeftJustifiedTitleTableViewCellViewModel: FakeLeftJustifiedTextTableViewCellViewModel!
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    fakeViewModel.dataSource = [MoreViewRowData(rowType: .about, maskedCorners: nil)]
//                    fakeLeftJustifiedTitleTableViewCellViewModel = FakeLeftJustifiedTextTableViewCellViewModel()
//                    fakeViewModel.getTableViewCellModelStubReturn = fakeLeftJustifiedTitleTableViewCellViewModel
//                    subject.viewModel = fakeViewModel
//
//                    returnedTableViewCell = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath)
//                }
//
//                it("returns a cell of the right type") {
//                    let actual = returnedTableViewCell
//                    let expected = LeftJustifiedTextTableViewCell.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//
//                it("calls the view model's getTableViewCellModel with the right row") {
//                    let actual = fakeViewModel.getTableViewCellModelCapturedRowParam
//
//                    expect(actual) == fakeIndexPath.row
//                }
//
//                it("sets the right view model on the cell") {
//                    let actual = (returnedTableViewCell as? LeftJustifiedTextTableViewCell)?.viewModel
//                    let expected = fakeLeftJustifiedTitleTableViewCellViewModel
//
//                    expect(actual) === expected
//                }
//            }
        }
        
        describe("UITableViewDelegate") {
            // TODO: figure out nav stuff
//            describe("tableView(_:didSelectRowAt:)") {
//                context("help row selected") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    beforeEach {
//                        fakeViewModel.dataSource = [.help]
//                        subject.tableView(subject.tableView, didSelectRowAt: indexPath)
//                    }
//
//                    it("presents the right view controller") {
//                        let actual = fakeControllerPresenter.capturedPresentedController
//                        let expected = HelpViewController.self
//
//                        expect(actual).to(beAKindOf(expected))
//                    }
//                }
//
//                context("about row selected") {
//                    let indexPath = IndexPath(row: 0, section: 0)
//                    beforeEach {
//                        fakeViewModel.dataSource = [.about]
//                        subject.tableView(subject.tableView, didSelectRowAt: indexPath)
//                    }
//
//                    it("presents the right view controller") {
//                        let actual = fakeControllerPresenter.capturedPresentedController
//                        let expected = AboutViewController.self
//
//                        expect(actual).to(beAKindOf(expected))
//                    }
//                }
//
//                context("leaveReview row selected") {
//
//                }
//            }
        }
    }
}

class FakeMoreViewModel: MoreViewModelProtocol {
    var dataSource: [MoreViewRowData] = []
    
    var stubTitleText: String?

    var titleText: String {
        stubTitleText ?? ""
    }

    var leaveReviewURL: URL?

    var versionString: String = "fakeVersionString"
    
    var stubCompanyNameString: String?

    var companyNameString: String {
        stubCompanyNameString ?? ""
    }
    
    var viewControllerDelegate: MoreViewModelViewControllerDelegate?
    
    var heightForRowCapturedIndexPathParam: IndexPath?
    var heightForRowStubReturn: CGFloat?

    func heightForRow(at indexPath: IndexPath) -> CGFloat {
        heightForRowCapturedIndexPathParam = indexPath
        return heightForRowStubReturn ?? 0.0
    }
    
    var numberOfRowsCapturedSectionParam: Int?
    var numberOfRowsStubReturn: Int?

    func numberOfRows(
        inSection section: Int
    ) -> Int {
        numberOfRowsCapturedSectionParam = section
        return numberOfRowsStubReturn ?? 0
    }

    var getLargeTitleTableViewHeaderViewModelStubReturn: FakeLargeTitleTableViewHeaderViewModel?

    func getLargeTitleTableViewHeaderViewModel(
        for section: Int
    ) -> LargeTitleTableViewHeaderViewModelProtocol {
        return getLargeTitleTableViewHeaderViewModelStubReturn ?? FakeLargeTitleTableViewHeaderViewModel()
    }
    
    var getTableViewCellModelCapturedRowParam: Int?
    var getTableViewCellModelStubReturn: LeftJustifiedTextTableViewCellViewModelProtocol?
    
    func getTableViewCellModel(
        forRow row: Int
    ) -> LeftJustifiedTextTableViewCellViewModelProtocol {
        getTableViewCellModelCapturedRowParam = row
        return getTableViewCellModelStubReturn ?? FakeLeftJustifiedTextTableViewCellViewModel()
    }
}
