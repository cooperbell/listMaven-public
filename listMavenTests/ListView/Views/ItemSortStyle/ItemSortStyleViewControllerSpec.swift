//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ItemSortStyleViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: ItemSortStyleViewController!
//        var fakeViewModel: FakeItemSortStyleViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "ItemSortStyleView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "ItemSortStyleView")
//                as? ItemSortStyleViewController
//            
//            fakeViewModel = FakeItemSortStyleViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenImage = FakeMavenImage()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//            
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.mavenImage = fakeMavenImage
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//            
//            subject.loadViewIfNeeded()
//        }
//        
//        describe("viewDidLoad") {
//            beforeEach {
//                fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.viewDidLoad()
//            }
//            
//            describe("setup") {
//                it("assigns the view model's view controller delegate to the subject") {
//                    let actual = subject.viewModel?.viewControllerDelegate
//                    let expected = subject
//                    
//                    expect(actual) === expected
//                }
//                
//                it("sets the right value for screenTimeoutMinutes") {
//                    let actual = subject.screenTimeoutMinutes
//                    let expected: Double = 3
//                    
//                    expect(actual) == expected
//                }
//                
//                describe("view styling") {
//                    describe("dimmer view") {
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[0]
//                                let expected = MavenColor.dimmerView
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.dimmerView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("it sets the right alpha") {
//                            let actual = subject.dimmerView.alpha
//                            let expected: CGFloat = 0
//                            
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("card view") {
//                        describe("background color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[1]
//                                let expected = MavenColor.cardBackgroundView
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.cardView.backgroundColor?.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        it("sets the right clipsToBounds") {
//                            let actual = subject.cardView.clipsToBounds
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right masked corners") {
//                            let actual = subject.cardView.layer.maskedCorners
//                            let expected = MaskedCorners.top.rawValue
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right cornerRadius") {
//                            let actual = subject.cardView.layer.cornerRadius
//                            let expected: CGFloat = MavenConstants.cornerRadiusDefault
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        describe("shadow properties") {
//                            it("sets the right color") {
//                                let actual = subject.cardView.layer.shadowColor
//                                let expected = UIColor.listActionsViewShadow.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right offset") {
//                                let actual = subject.cardView.layer.shadowOffset
//                                let expected = CGSize(width: 0, height: 10)
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right radius") {
//                                let actual = subject.cardView.layer.shadowRadius
//                                let expected: CGFloat = 33
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right opacity") {
//                                let actual = subject.cardView.layer.shadowOpacity
//                                let expected: Float = 0.25
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//                
//                describe("subview setup") {
//                    describe("table view") {
//                        it("sets the right dataSource") {
//                            let actual = subject.tableView.dataSource
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right delegate") {
//                            let actual = subject.tableView.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right separatorStyle") {
//                            let actual = subject.tableView.separatorStyle
//                            let expected = UITableViewCell.SeparatorStyle.none
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right boolean on isScrollEnabled") {
//                            let actual = subject.tableView.isScrollEnabled
//                            
//                            expect(actual).to(beFalse())
//                        }
//                        
//                        it("registers the RadioButtonOptionTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "RadioButtonOptionTableViewCell" }
//                            
//                            expect(actual).to(beTrue())
//                        }
//                    }
//                    
//                    describe("dimmer view") {
//                        it("sets user interaction enabled to true on the dimmer view") {
//                            let actual = subject.dimmerView.isUserInteractionEnabled
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        describe("dimmer view tap gesture setup") {
//                            it("adds a tap gesture recognizer to the dimmer view") {
//                                let actual = subject
//                                    .dimmerView
//                                    .gestureRecognizers?
//                                    .contains { $0.isKind(of: UITapGestureRecognizer.self) }
//                                
//                                expect(actual).to(beTrue())
//                            }
//                        }
//                    }
//                    
//                    describe("close button") {
//                        describe("image") {
//                            context("normal state") {
//                                it("calls mavenImage's fromFile method with the right case") {
//                                    let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                                    let expected = ImageName.closeBlueGray
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right image for normal state") {
//                                    let actual = subject.closeButton.image(for: .normal)?.pngData()
//                                    let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                            
//                            context("highlighted state") {
//                                it("calls mavenImage's fromFile method with the right case") {
//                                    let actual = fakeMavenImage.fromFileCapturedImageNamedParam[1]
//                                    let expected = ImageName.closeHighlighted
//                                    
//                                    expect(actual) == expected
//                                }
//                                
//                                it("sets the right image for normal state") {
//                                    let actual = subject.closeButton.image(for: .highlighted)?.pngData()
//                                    let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                                    
//                                    expect(actual) == expected
//                                }
//                            }
//                        }
//                    }
//                    
//                    describe("titleLabel") {
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[2]
//                                let expected = MavenColor.labelPrimary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.titleLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//            }
//        }
//        
//        // MARK: - UITableViewDataSource
//        
//        describe("UITableViewDataSource") {
//            describe("tableView(_:numberOfRowsInSection:)") {
//                beforeEach {
//                    fakeViewModel.dataSource =
//                        [
//                            (itemSortStyle: .custom, selected: true)
//                        ]
//                }
//                it("returns the right number") {
//                    let actual = subject.tableView(subject.tableView, numberOfRowsInSection: 0)
//                    let expected = fakeViewModel.dataSource.count
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("tableView(_:cellForRowAt:)") {
//                var fakeReturnedViewModel: FakeRadioButtonOptionTableViewCellViewModel!
//                var returnedCell: UITableViewCell!
//                beforeEach {
//                    fakeReturnedViewModel = FakeRadioButtonOptionTableViewCellViewModel()
//                    fakeViewModel.getItemSortStyleOptionViewModelStubReturn = fakeReturnedViewModel
//                    fakeViewModel.dataSource =
//                        [
//                            (itemSortStyle: .custom, selected: true)
//                        ]
//                    returnedCell = subject.tableView(subject.tableView, cellForRowAt: IndexPath(row: 0, section: 0))
//                }
//                it("returns a table view cell of the right type") {
//                    let actual = returnedCell
//                    let expected = RadioButtonOptionTableViewCell.self
//
//                    expect(actual).to(beAnInstanceOf(expected))
//                }
//
//                it("sets the right view model on the cell") {
//                    let actual = (returnedCell as? RadioButtonOptionTableViewCell)?.viewModel
//                    let expected = fakeReturnedViewModel
//
//                    expect(actual) === expected
//                }
//            }
//        }
//        
//        // MARK: - UITableViewDelegate
//        
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForRowAt:)") {
//                it("returns the right value") {
//                    let actual = subject.tableView(subject.tableView, heightForRowAt: IndexPath(row: 0, section: 0))
//                    let expected = fakeViewModel.cellHeight
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("tableView(_:didSelectRowAt:)") {
//                let fakeIndexPath = IndexPath(row: 0, section: 0)
//                beforeEach {
//                    subject.tableView(subject.tableView, didSelectRowAt: fakeIndexPath)
//                }
//                it("calls the view model's optionSelected func with the right indexPath") {
//                    let actual = fakeViewModel.optionSelectedCapturedIndexPath
//                    let expected = fakeIndexPath
//                    
//                    expect(actual) == expected
//                }
//            }
//            
////            describe("tableView(_:didHighlightRowAt:)") {
////                let fakeIndexPath = IndexPath(row: 0, section: 0)
////                beforeEach {
////                    fakeViewModel.dataSource =
////                        [
////                            (itemSortStyle: .custom, selected: true)
////                        ]
////                    subject.tableView(subject.tableView, didHighlightRowAt: fakeIndexPath)
////                }
////
////                it("sets the right background color on the cell") {
////                    let actual = subject.tableView(subject.tableView, cellForRowAt: fakeIndexPath).backgroundColor?.cgColor
////                    let expected = UIColor.clear.cgColor
////
////                    expect(actual) == expected
////                }
////            }
////
////            describe("tableView(_:didUnhighlightRowAt:)") {
////
////            }
//        }
//        
////        // MARK: - ItemSortStyleViewModelViewControllerDelegate
////
////        describe("ItemSortStyleViewModelViewControllerDelegate") {
////
////        }
//    }
//}
//
//class FakeItemSortStyleViewModel: ItemSortStyleViewModelProtocol {
//    var dataSource: [(itemSortStyle: List.ItemSortStyle, selected: Bool)] = []
//    
//    var cellHeight: CGFloat = 50
//    
//    var delegate: ItemSortStyleViewModelDelegate?
//    
//    var viewControllerDelegate: ItemSortStyleViewModelViewControllerDelegate?
//    
//    var optionSelectedCapturedIndexPath: IndexPath?
//    
//    func optionSelected(at indexPath: IndexPath) {
//        optionSelectedCapturedIndexPath = indexPath
//    }
//    
//    var getItemSortStyleOptionViewModelCapturedIndexPath: IndexPath?
//    var getItemSortStyleOptionViewModelStubReturn: RadioButtonOptionTableViewCellViewModelProtocol?
//    
//    func getItemSortStyleOptionViewModel(
//        at indexPath: IndexPath
//    ) -> RadioButtonOptionTableViewCellViewModelProtocol {
//        getItemSortStyleOptionViewModelCapturedIndexPath = indexPath
//        return getItemSortStyleOptionViewModelStubReturn ?? FakeRadioButtonOptionTableViewCellViewModel()
//    }
//}
