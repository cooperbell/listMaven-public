//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CentertitleTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: CenterTitleTableViewCell!
//        var fakeViewModel: FakeCenterTitleTableViewCellViewModel!
//        
//        beforeEach {
//            subject = CenterTitleTableViewCell.newInstance()
//            fakeViewModel = FakeCenterTitleTableViewCellViewModel()
//        }
//        
//        describe("setup methods") {
//            describe("setCellUI") {
//                beforeEach {
//                    fakeViewModel.selectionStyle = .gray
//                    fakeViewModel.titleText = "FakeTitleText"
//                    fakeViewModel.titleFont = FontFactory.stubFont()
//                    fakeViewModel.titleTextColor = .blue
//                    fakeViewModel.yOffset = 5
//                    subject.viewModel = fakeViewModel
//                }
//                
//                it("sets the right selection style") {
//                    let actual = subject.selectionStyle
//                    let expected = fakeViewModel.selectionStyle
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("titleLabel") {
//                    context("viewModel's attributedTitle var exists") {
//                        beforeEach {
//                            fakeViewModel.attributedTitle = "fakeTitle".underlined
//                            subject.viewModel = fakeViewModel
//                        }
//                        
//                        it("sets the right value on the attributedText field") {
//                            let actual = subject.titleLabel.attributedText?.isEqual(to: fakeViewModel.attributedTitle!)
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                    
//                    context("viewModel's attributedTitle var does not exist") {
//                        it("sets the right text") {
//                            let actual = subject.titleLabel.text
//                            let expected = fakeViewModel.titleText
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right font") {
//                            let actual = subject.titleLabel.font
//                            let expected = fakeViewModel.titleFont
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.titleLabel.textColor.cgColor
//                            let expected = fakeViewModel.titleTextColor?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right constant on the center Y constraint") {
//                            let actual = subject.titleLabelCenterYConstraint.constant
//                            let expected = fakeViewModel.yOffset
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("public methods") {
//            describe("updateTitle(_:)") {
//                let fakeNewTitleText = "fakeNewTitleText"
//                beforeEach {
//                    fakeViewModel.titleText = "FakeTitleText"
//                    subject.viewModel = fakeViewModel
//                    
//                    subject.updateTitle(fakeNewTitleText)
//                }
//                
//                it("sets the right text on the titleLabel") {
//                    let actual = subject.titleLabel.text
//                    let expected = fakeNewTitleText
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeCenterTitleTableViewCellViewModel: CenterTitleTableViewCellViewModelProtocol {
//    var titleText: String?
//    
//    var titleFont: UIFont?
//    
//    var titleTextColor: UIColor?
//
//    var attributedTitle: NSAttributedString?
//    
//    var yOffset: CGFloat?
//
//    var horizontalConstraints: CGFloat?
//    
//    var selectionStyle: UITableViewCell.SelectionStyle = .none
//}
