import Quick
import Nimble

@testable import listMaven
import CoreGraphics

class RadioButtonOptionsViewModelSpec: QuickSpec {
    override func spec() {
        var subject: RadioButtonOptionsViewModel!
        var fakeMavenUtils: FakeMavenUtils!
        var fakeMavenColors: FakeMavenColors!
        var fakeDelegate: FakeRadioButtonOptionsViewModelDelegate!
        var fakeViewControllerDelegate: FakeBottomCardModalViewModelViewControllerDelegate!
        
        beforeEach {
            fakeMavenUtils = FakeMavenUtils()
            fakeMavenColors = FakeMavenColors()
            fakeDelegate = FakeRadioButtonOptionsViewModelDelegate()
            fakeViewControllerDelegate = FakeBottomCardModalViewModelViewControllerDelegate()
        }
        
        describe("init") {
            let fakeTitle = "fakeTitle"
            let fakeOptions = RadioOptionFactory.stubArray()
            beforeEach {
                subject = RadioButtonOptionsViewModel(
                    title: fakeTitle,
                    options: fakeOptions,
                    delegate: fakeDelegate)
                
            }
            
            it("sets the data source correctly") {
                let actual = subject.dataSource
                let expected = fakeOptions
                
                expect(actual) == expected
            }
            
            it("sets the delegate correctly") {
                let actual = subject.delegate
                let expected = fakeDelegate
                
                expect(actual) === expected
            }
        
            it("sets the titleText property correctly") {
                let actual = subject.titleText
                let expected = fakeTitle
                
                expect(actual) == expected
            }
        }
        
        describe("Public properties") {
            describe("titleText") {
                let fakeTitle = "fakeTitle"
                beforeEach {
                    subject = RadioButtonOptionsViewModel(
                        title: fakeTitle,
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    
                }
                
                it("returns the right string") {
                    let actual = subject.titleText
                    let expected = fakeTitle
                    
                    expect(actual) == expected
                }
            }
            
            describe("numberOfSections") {
                beforeEach {
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    
                }
                
                it("returns the right value") {
                    let actual = subject.numberOfSections
                    let expected = 1
                    
                    expect(actual) == expected
                }
            }
            
            describe("showCloseButton") {
                it("returns the right boolean") {
                    let actual = subject.showCloseButton
                    
                    expect(actual).to(beTrue())
                }
            }
            
            describe("screenTimeoutMinutes") {
                beforeEach {
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    
                }
                
                it("returns the right value") {
                    let actual = subject.screenTimeoutMinutes
                    let expected: Double = 3
                    
                    expect(actual) == expected
                }
            }
            
//            describe("cellTypes") {
//                beforeEach {
//                    subject = RadioButtonOptionsViewModel(
//                        options: RadioOptionFactory.stubArray(),
//                        delegate: fakeDelegate)
//
//                }
//
//                it("returns the right cell types") {
//                    let actual = subject.cellTypes
//                    let expected: [UITableViewCell.Type] = [RadioButtonOptionTableViewCell.self]
//
//                    expect(actual) === expected
//                }
//            }
            
            describe("contentHeight") {
                let fakeOptions = RadioOptionFactory.stubArray()
                var returnedValue: CGFloat!
                beforeEach {
                    fakeMavenUtils.getSafeAreaBottomHeightStubReturn = 77
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: fakeOptions,
                        delegate: fakeDelegate)
                    
                    subject.mavenUtils = fakeMavenUtils
                    returnedValue = subject.contentHeight
                }
                
                it("calls MavenUtils' getSafeAreaBottomHeight method") {
                    let actual = fakeMavenUtils.getSafeAreaBottomHeightCalled
                    
                    expect(actual).to(beTrue())
                }
                
                it("returns the right value") {
                    let actual = returnedValue
                    let expected: CGFloat = CGFloat(fakeOptions.count * 40) + fakeMavenUtils.getSafeAreaBottomHeightStubReturn!
                    
                    expect(actual) == expected
                }
            }
            
            describe("tableViewTopConstraint") {
                beforeEach {
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    
                }
                
                it("returns the right value") {
                    let actual = subject.tableViewTopConstraint
                    let expected = BottomCardModalViewController.TableViewTopConstraint.normal
                    
                    expect(actual) == expected
                }
            }
        }
        
        describe("Public methods") {
            describe("getCell(at:tableView:)") {
                let indexPath = IndexPath(row: 0, section: 0)
                var fakeTableView: UITableView!
                var returnedCell: UITableViewCell!
                
                beforeEach {
                    fakeTableView = UITableView()
                    fakeTableView.registerCell(ofType: RadioButtonOptionTableViewCell.self)
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    
                    returnedCell = subject.getCell(at: indexPath, tableView: fakeTableView)
                }
                
                it("returns a cell of the right type") {
                    let actual = returnedCell
                    let expected = RadioButtonOptionTableViewCell.self
                    
                    expect(actual).to(beAnInstanceOf(expected))
                }
                
                it("sets a view model of the right type on the cell") {
                    let actual = (returnedCell as? RadioButtonOptionTableViewCell)?.viewModel
                    let expected = RadioButtonOptionTableViewCellViewModel.self
                    
                    expect(actual).to(beAnInstanceOf(expected))
                }
            }
            
            describe("heightForRow(at:)") {
                let indexPath = IndexPath(row: 0, section: 0)
                beforeEach {
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    
                }
                
                it("returns the right value") {
                    let actual = subject.heightForRow(at: indexPath)
                    let expected: CGFloat = 40
                    
                    expect(actual) == expected
                }
            }
            
            describe("rowSelected(at:)") {
                context("row is not already selected") {
                    let indexPath = IndexPath(row: 0, section: 0)
                    var fakeOptions: [RadioOption]!
                    beforeEach {
                        fakeOptions = [RadioOptionFactory.stub(selected: false), RadioOptionFactory.stub(selected: false)]
                        subject = RadioButtonOptionsViewModel(
                            title: "",
                            options: fakeOptions,
                            delegate: fakeDelegate)
                        subject.delegate = fakeDelegate
                        subject.viewControllerDelegate = fakeViewControllerDelegate
                        
                        subject.rowSelected(at: indexPath)
                        
                    }
                    
                    it("updates the datasource correctly") {
                        fakeOptions[0].selected = true
                        
                        let actual = subject.dataSource
                        let expected = fakeOptions
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the viewControllerDelegate's reloadTableView method") {
                        let actual = fakeViewControllerDelegate.reloadTableViewCalled
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("calls the delegate's optionSelected method with the right option") {
                        let actual = fakeDelegate.optionSelectedCapturedOptionParam
                        let expected = fakeOptions[0]
                        
                        expect(actual) == expected
                    }
                    
                    it("calls the viewControllerDelegate's DismissSelf method") {
                        let actual = fakeViewControllerDelegate.dismissSelfCalled
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("row is already selected") {
                    let indexPath = IndexPath(row: 0, section: 0)
                    var fakeOptions: [RadioOption]!
                    beforeEach {
                        fakeOptions = [RadioOptionFactory.stub(selected: true), RadioOptionFactory.stub(selected: false)]
                        subject = RadioButtonOptionsViewModel(
                            title: "",
                            options: fakeOptions,
                            delegate: fakeDelegate)
                        subject.delegate = fakeDelegate
                        subject.viewControllerDelegate = fakeViewControllerDelegate
                        
                        subject.rowSelected(at: indexPath)
                        
                    }
                    
                    it("does not update the datasource") {
                        let actual = subject.dataSource
                        let expected = fakeOptions
                        
                        expect(actual) == expected
                    }
                    
                    it("does not call the viewControllerDelegate's reloadTableView method") {
                        let actual = fakeViewControllerDelegate.reloadTableViewCalled
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("rowHighlighted(at:)") {
                let indexPath = IndexPath(row: 0, section: 0)
                beforeEach {
                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    subject.colors = fakeMavenColors
                    subject.viewControllerDelegate = fakeViewControllerDelegate
                    
                    subject.rowHighlighted(at: indexPath)
                }
                
                it("calls the MavenColors' get method with the right MavenColor") {
                    let actual = fakeMavenColors.getCapturedColorParam[0]
                    let expected = MavenColor.highlightedSecondary
                    
                    expect(actual) == expected
                }
                
                it("calls the view controller delegate's setCellBackgroundColorTo method with the right color") {
                    let actual = fakeViewControllerDelegate.setCellBackgroundColorToCapturedColorParam?.cgColor
                    let expected = fakeMavenColors.getStubReturn?.cgColor
                    
                    expect(actual) == expected
                }
                
                it("calls the view controller delegate's setCellBackgroundColorTo method with the right IndexPath") {
                    let actual = fakeViewControllerDelegate.setCellBackgroundColorToCapturedIndexPath
                    let expected = indexPath
                    
                    expect(actual) == expected
                }
            }
            
            describe("rowUnhighlighted(at:)") {
                let indexPath = IndexPath(row: 0, section: 0)
                beforeEach {
                    subject = RadioButtonOptionsViewModel(
                        title: "",
                        options: RadioOptionFactory.stubArray(),
                        delegate: fakeDelegate)
                    subject.viewControllerDelegate = fakeViewControllerDelegate
                    
                    subject.rowUnhighlighted(at: indexPath)
                }
                
                it("calls the view controller delegate's setCellBackgroundColorTo method with the right color") {
                    let actual = fakeViewControllerDelegate.setCellBackgroundColorToCapturedColorParam?.cgColor
                    let expected = UIColor.clear.cgColor
                    
                    expect(actual) == expected
                }
                
                it("calls the view controller delegate's setCellBackgroundColorTo method with the right IndexPath") {
                    let actual = fakeViewControllerDelegate.setCellBackgroundColorToCapturedIndexPath
                    let expected = indexPath
                    
                    expect(actual) == expected
                }
            }
        }
    }
}

class FakeRadioButtonOptionsViewModelDelegate: RadioButtonOptionsViewModelDelegate {
    var optionSelectedCapturedOptionParam: RadioOption?
    var optionSelectedCapturedTagParam: Int?

    func radioButtonOptionsViewModel(
        _ radioButtonOptionsViewModel: BottomCardModalViewModelProtocol,
        optionSelected option: RadioOption,
        tag: Int?
    ) {
        optionSelectedCapturedOptionParam = option
        optionSelectedCapturedTagParam = tag
    }
}

class FakeBottomCardModalViewModelViewControllerDelegate: BottomCardModalViewModelViewControllerDelegate {
    var showOkayAlertCapturedTitleParam: String?
    var showOkayAlertCapturedMessageParam: String?
    var showOkayAlertStubCompletion = false

    func bottomCardModalViewModelShowOkayAlert(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        title: String,
        message: String?,
        completion: (() -> Void)?
    ) {
        showOkayAlertCapturedTitleParam = title
        showOkayAlertCapturedMessageParam = message
        if showOkayAlertStubCompletion {
            completion?()
        }
    }
    
    var reloadTableViewCalled = false

    func bottomCardModalViewModelReloadTableView(
        _ chooseThemeViewModel: BottomCardModalViewModelProtocol
    ) {
        reloadTableViewCalled = true
    }
    
    var dismissSelfCalled = false

    func bottomCardModalViewModelDismissSelf(
        _ chooseThemeViewModel: BottomCardModalViewModelProtocol,
        completion: (() -> Void)?
    ) {
        dismissSelfCalled = true
        completion?()
    }
    
    var setCellBackgroundColorToCapturedColorParam: UIColor?
    var setCellBackgroundColorToCapturedIndexPath: IndexPath?

    func bottomCardModalViewModel(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        setCellBackgroundColorTo color: UIColor,
        at indexPath: IndexPath
    ) {
        setCellBackgroundColorToCapturedColorParam = color
        setCellBackgroundColorToCapturedIndexPath = indexPath
    }

    var toggleLoadingAnimationCapturedShowParam: [Bool] = []
    
    func bottomCardModalViewModel(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        toggleLoadingAnimation show: Bool,
        completion: (() -> Void)?
    ) {
        toggleLoadingAnimationCapturedShowParam.append(show)
        completion?()
    }
    
    var showErrorAlertCalled = false
    var showErrorAlertCapturedTitleParam: String?
    var showErrorAlertCapturedMessageParam: String?
    
    func bottomCardModalViewModelShowOkayAlert(
        _ bottomCardModalViewModel: BottomCardModalViewModelProtocol,
        title: String,
        message: String?
    ) {
        showErrorAlertCalled = true
        showErrorAlertCapturedTitleParam = title
        showErrorAlertCapturedMessageParam = message
    }
}
