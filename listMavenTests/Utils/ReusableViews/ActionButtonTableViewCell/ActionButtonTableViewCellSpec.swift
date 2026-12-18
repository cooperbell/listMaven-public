//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ActionButtonTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: ActionButtonTableViewCell!
//        var fakeViewModel: FakeActionButtonTableViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = ActionButtonTableViewCell.newInstance()
//            fakeViewModel = FakeActionButtonTableViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeColors
//        }
//        
//        describe("Lifecycle methods") {
//            describe("awakeFromNib") {
//                it("sets the right value for the selectionStyle") {
//                    let actual = subject.selectionStyle
//                    let expected = UITableViewCell.SelectionStyle.none
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("setCellUI") {
//            beforeEach {
//                fakeViewModel.backgroundColor = UIColor.magenta
//                fakeViewModel.cornerRadius = 99
//                fakeViewModel.horizontalConstraintConstant = 44
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("buttonSetup") {
//                describe("title setup") {
//                    describe("view model's attributedTitle existence") {
//                        context("true") {
//                            beforeEach {
//                                fakeViewModel.titleText = nil
//                                fakeViewModel.titleTextColor = nil
//                                fakeViewModel.attributedTitle = NSAttributedStringFactory.stub()
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right NSAttributedString on the attributedTitle property") {
//                                let actual = subject.actionButton.attributedTitle(for: .normal)
//                                let expected = fakeViewModel.attributedTitle
//                                
//                                expect(actual?.isEqual(to: expected!)).to(beTrue())
//                            }
//                        }
//                        
//                        context("false") {
//                            beforeEach {
//                                fakeViewModel.titleText = "fakeTitleText"
//                                fakeViewModel.titleTextColor = .yellow
//                                fakeViewModel.attributedTitle = nil
//                                
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right title") {
//                                let actual = subject.actionButton.title(for: .normal)
//                                let expected = fakeViewModel.titleText
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right titleColor") {
//                                let actual = subject.actionButton.titleColor(for: .normal)?.cgColor
//                                let expected = fakeViewModel.titleTextColor?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                describe("background color") {
//                    describe("viewModel's initialEnabled state") {
//                        context("true") {
//                            beforeEach {
//                                fakeViewModel.initialEnabled = true
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right backgroundColor") {
//                                let actual = subject.actionButton.backgroundColor?.cgColor
//                                let expected = fakeViewModel.backgroundColor.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        context("false") {
//                            beforeEach {
//                                fakeViewModel.initialEnabled = false
//                                fakeColors.getStubReturn = ColorFactory.fakeColor
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("calls the MavenColors' get method with the right name") {
//                                let actual = fakeColors.getCapturedColorParam[0]
//                                let expected = MavenColor.disabled
//                                
//                                expect(actual) == expected
//                            }
//
//                            it("sets the right backgroundColor") {
//                                let actual = subject.actionButton.backgroundColor?.cgColor
//                                let expected = fakeColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                it("sets the right corner radius") {
//                    let actual = subject.actionButton.layer.cornerRadius
//                    let expected = fakeViewModel.cornerRadius
//                    
//                    expect(actual) == expected
//                }
//
//                describe("shadow properties") {
//                    describe("viewModel's initialEnabled state") {
//                        context("true") {
//                            beforeEach {
//                                fakeViewModel.initialEnabled = true
//                                subject.viewModel = fakeViewModel
//                            }
//                            describe("theme") {
//                                context("dark") {
//                                    beforeEach {
//                                        fakeMavenTheme.theme = .dark
//                                        subject.viewModel = fakeViewModel
//                                    }
//                                    
//                                    it("sets the right opacity") {
//                                        let actual = subject.actionButton.layer.shadowOpacity
//                                        let expected: Float = 0
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                                
//                                context("light") {
//                                    beforeEach {
//                                        fakeMavenTheme.theme = .light
//                                        subject.viewModel = fakeViewModel
//                                    }
//                                    
//                                    it("sets the right color") {
//                                        let actual = subject.actionButton.layer.shadowColor
//                                        let expected = UIColor.createShadowGray(val: 223).cgColor
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("sets the right radius") {
//                                        let actual = subject.actionButton.layer.shadowRadius
//                                        let expected: CGFloat = 15
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("sets the right offset") {
//                                        let actual = subject.actionButton.layer.shadowOffset
//                                        let expected = CGSize(width: 0, height: 10)
//                                        
//                                        expect(actual) == expected
//                                    }
//                                    
//                                    it("sets the right opacity") {
//                                        let actual = subject.actionButton.layer.shadowOpacity
//                                        let expected: Float = 0.1
//                                        
//                                        expect(actual) == expected
//                                    }
//                                }
//                            }
//                        }
//                        
//                        context("false") {
//                            beforeEach {
//                                fakeViewModel.initialEnabled = false
//                                subject.viewModel = fakeViewModel
//                            }
//                            
//                            it("sets the right opacity") {
//                                let actual = subject.actionButton.layer.shadowOpacity
//                                let expected: Float = 0.0
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//            }
//            
//            describe("horizontal constraints") {
//                it("sets the right constant on the leadingConstraint") {
//                    let actual = subject.leadingConstraint.constant
//                    let expected = fakeViewModel.horizontalConstraintConstant
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right constant on the trailingConstraint") {
//                    let actual = subject.trailingConstraint.constant
//                    let expected = fakeViewModel.horizontalConstraintConstant
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("Callbacks") {
//            describe("actionButtonTapped") {
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                    
//                    subject.actionButtonTapped(Any.self)
//                }
//                
//                it("calls the viewModel's ButtonTapped method") {
//                    let actual = fakeViewModel.buttonTappedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//    }
//}
//
//class FakeActionButtonTableViewCellViewModel: ActionButtonTableViewCellViewModelProtocol {
//    var titleText: String? = "fakeTitleText"
//    
//    var titleTextColor: UIColor? = .black
//    
//    var attributedTitle: NSAttributedString?
//
//    var subtitleText: String?
//
//    var backgroundColor: UIColor = .red
//    
//    var cornerRadius: CGFloat = 0.0
//    
//    var stubAttachHighlightChangeCallback: Bool?
//
//    var attachHighlightChangeCallback: Bool {
//        stubAttachHighlightChangeCallback ?? false
//    }
//    
//    var highlightColor: UIColor?
//    
//    var horizontalConstraintConstant: CGFloat = 9
//    
//    var centerYOffset: CGFloat = 5
//
//    var initialEnabled: Bool = true
//
//    var delegate: ActionButtonTableViewCellViewModelDelegate?
//    
//    var buttonTappedCalled = false
//
//    func buttonTapped() {
//        buttonTappedCalled = true
//    }
//}
