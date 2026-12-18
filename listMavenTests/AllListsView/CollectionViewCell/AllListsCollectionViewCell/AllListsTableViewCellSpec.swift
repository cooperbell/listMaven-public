//import Quick
//import Nimble
//
//@testable import listMaven
//
//class AllListsTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: AllListsTableViewCell!
//        var fakeViewModel: FakeAllListsTableViewCellViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            subject = AllListsTableViewCell.newInstance()
//            fakeViewModel = FakeAllListsTableViewCellViewModel()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//        
//        describe("awakeFromNib") {
//            it("sets the right selection style") {
//                let actual = subject.selectionStyle
//                let expected = UITableViewCell.SelectionStyle.none
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("viewModel didSet") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                fakeViewModel.removeButtonImage = ImageFactory.fakeImage
//                subject.viewModel = fakeViewModel
//            }
//            
//            describe("stylizeView") {
//                it("sets the right background color on the contentView") {
//                    let actual = subject.contentView.backgroundColor?.cgColor
//                    let expected = UIColor.clear.cgColor
//                    
//                    expect(actual) == expected
//                }
//                
//                it("sets the right corner radius on the list progress bar") {
//                    let actual = subject.listProgressBar.layer.cornerRadius
//                    let expected = subject.listProgressBar.frame.height / 2
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("cellBackgroundView") {
//                    describe("background color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.backgroundSecondary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.cellBackgroundView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    it("sets the right corner radius") {
//                        let actual = subject.cellBackgroundView.layer.cornerRadius
//                        let expected: CGFloat = 20
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("shadow properties") {
//                        describe("theme") {
//                            context("light") {
//                                beforeEach {
//                                    fakeMavenTheme.theme = .light
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("sets the right color") {
//                                    let actual = subject.cellBackgroundView.layer.shadowColor
//                                    let expected = UIColor.shadowGray2.cgColor
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right radius") {
//                                    let actual = subject.cellBackgroundView.layer.shadowRadius
//                                    let expected: CGFloat = 6
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right opacity") {
//                                    let actual = subject.cellBackgroundView.layer.shadowOpacity
//                                    let expected: Float = 1
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("dark") {
//                                beforeEach {
//                                    fakeMavenTheme.theme = .dark
//                                    subject.viewModel = fakeViewModel
//                                }
//                                
//                                it("sets the right opacity") {
//                                    let actual = subject.cellBackgroundView.layer.shadowOpacity
//                                    let expected: Float = 0
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                }
//                
//                describe("listProgressBar") {
//                    it("sets the right background color") {
//                        let actual = subject.listProgressBar.backgroundColor?.cgColor
//                        let expected = UIColor.clear.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    describe("progressTintColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[1]
//                            let expected = MavenColor.labelPrimary
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.listProgressBar.progressTintColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("trackTintColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.progressBarTrackTint
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right color") {
//                            let actual = subject.listProgressBar.trackTintColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//            
//            describe("setCellUI") {
//                describe("setupGreetingLabel") {
//                    describe("listNameLabel") {
//                        it("sets the right text") {
//                            let actual = subject.listNameLabel.text
//                            let expected = fakeViewModel.listNameText
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[3]
//                                let expected = MavenColor.labelPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.listNameLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                    
//                    describe("itemCountLabel") {
//                        it("sets the right text") {
//                            let actual = subject.itemCountLabel.text
//                            let expected = fakeViewModel.itemCountText
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[4]
//                                let expected = MavenColor.labelSecondary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.itemCountLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                
//                    describe("listProgressBar") {
//                        it("sets the right value on the listProgressBar") {
//                            let actual = subject.listProgressBar.progress
//                            let expected = fakeViewModel.progressBarValue
//                            
//                            expect(actual) == expected
//                        }
//                    }
//
//                }
//                
//                describe("remove button") {
//                    it("sets the right image for the remove button") {
//                        let actual = subject.removeButton.image(for: .normal)?.pngData()
//                        let expected = fakeViewModel.removeButtonImage?.pngData()
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("correctly sets the isHidden property of the remove button") {
//                        let actual = subject.removeButton.isHidden
//                        let expected = fakeViewModel.hideRemoveButton
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//        
//        // MARK: - callbacks
//        
//        describe("callbacks") {            
//            describe("removeButtonTapped(_:)") {
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                    subject.removeButtonTapped(Any.self)
//                }
//                
//                it("calls the view model's removeListButtonPressed method") {
//                    let actual = fakeViewModel.removeButtonPressedCalled
//                    
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//    }
//}
//
//class FakeAllListsTableViewCellViewModel: AllListsTableViewCellViewModelProtocol {
//    var listNameText: String = "fakeListName"
//
//    var itemCountText: String? = "fakeItemCountText"
//            
//    var progressBarValue: Float = 0.5
//        
//    var removeButtonImage: UIImage?
//
//    var hideRemoveButton: Bool = false
//
//    var mavenImage: MavenImageProtocol = FakeMavenImage()
//
//    var delegate: AllListsTableViewCellViewModelDelegate?
//    
//    var removeButtonPressedCalled = false
//    
//    func removeButtonPressed() {
//        removeButtonPressedCalled = true
//    }
//}
