//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategorySortStyleViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: CategorySortStyleViewController!
//        var fakeViewModel: FakeCategorySortStyleViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenImage: FakeMavenImage!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "CategorySortStyleView",
//                bundle: nil)
//            
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "CategorySortStyleView")
//                as? CategorySortStyleViewController
//            
//            fakeViewModel = FakeCategorySortStyleViewModel()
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
//            describe("setup") {
//                it("assigns the view model's viewControllerDelegate to the subject") {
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
//                        it("sets the right diffable data source on the table view") {
//                            let actual = subject.tableView.dataSource
//                            let expected = UITableViewDiffableDataSource<CategorySortStyleSection, listMaven.Category>.self
//                            
//                            expect(actual).to(beAnInstanceOf(expected))
//                        }
//                        
//                        it("sets the right delegate") {
//                            let actual = subject.tableView.delegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right boolean on dragInteractionEnabled") {
//                            let actual = subject.tableView.dragInteractionEnabled
//                            
//                            expect(actual).to(beTrue())
//                        }
//                        
//                        it("sets the right dragDelegate") {
//                            let actual = subject.tableView.dragDelegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right dropDelegate") {
//                            let actual = subject.tableView.dropDelegate
//                            let expected = subject
//                            
//                            expect(actual) === expected
//                        }
//                        
//                        it("sets the right boolean on alwaysBounceVertical") {
//                            let actual = subject.tableView.alwaysBounceVertical
//                            
//                            expect(actual).to(beFalse())
//                        }
//                        
//                        it("sets the right separatorStyle") {
//                            let actual = subject.tableView.separatorStyle
//                            let expected = UITableViewCell.SeparatorStyle.none
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("registers the DraggableCategoryTableViewCell nib") {
//                            let registeredNibs = subject.tableView.value(forKey: "_nibMap") as? [String:UINib]
//                            let actual = registeredNibs?.contains { $0.key == "DraggableCategoryTableViewCell" }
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
//                    describe("segmented control") {
//                        let fakeSegmentedControlDataSource: [List.CategorySortStyle] = [.aToz, .custom, .zToA]
//                        let fakeSelectedSegmentIndex = 0
//                        let fakeSegmentedTitle = "fakeSegmentedTitle"
//                        beforeEach {
//                            fakeViewModel.segmentedControlDataSource = fakeSegmentedControlDataSource
//                            fakeViewModel.selectedSegmentedIndex = fakeSelectedSegmentIndex
//                            fakeViewModel.getTitleForSegmentStubReturn = fakeSegmentedTitle
//                            subject.viewDidLoad()
//                        }
//                        
//                        it("sets the right number of segments") {
//                            let actual = subject.segmentedControl.numberOfSegments
//                            let expected = fakeSegmentedControlDataSource.count
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("sets the right title on the segments") {
//                            let actual = subject.segmentedControl.titleForSegment(at: 0)
//                            let expected = fakeSegmentedTitle
//                            
//                            expect(actual) == expected
//                        }
//                        
//                        it("selects the right segment") {
//                            let actual = subject.segmentedControl.selectedSegmentIndex
//                            let expected = fakeSelectedSegmentIndex
//                            
//                            expect(actual) == expected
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
//                    
//                    describe("drag and drop label visibility") {
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[3]
//                                let expected = MavenColor.labelSecondary
//                                
//                                expect(actual) == expected
//                            }
//                            
//                            it("sets the right color") {
//                                let actual = subject.dragAndDropLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//                                
//                                expect(actual) == expected
//                            }
//                        }
//                        
//                        describe("visiblity") {
//                            context("view model's data source is not empty") {
//                                beforeEach {
//                                    fakeViewModel.dataSource = CategoryFactory.stubCategoryArray(numElements: 2)
//                                    subject.viewDidLoad()
//                                }
//                                
//                                it("shows the drag and drop label") {
//                                    let actual = subject.dragAndDropLabel.isHidden
//                                    
//                                    expect(actual).to(beFalse())
//                                }
//                            }
//                            
//                            context("view model's data source is empty") {
//                                beforeEach {
//                                    fakeViewModel.dataSource = []
//                                    subject.viewDidLoad()
//                                }
//                                
//                                it("hides the drag and drop label") {
//                                    let actual = subject.dragAndDropLabel.isHidden
//                                    
//                                    expect(actual).to(beTrue())
//                                }
//                            }
//                        }
//                    }
//                }
//            }
//        }
//        
//        describe("callbacks") {
//            describe("segmentedControlValueChanged") {
//                let fakeSelectedSegmentIndex = 0
//                beforeEach {
//                    fakeViewModel.segmentedControlDataSource = [.aToz, .custom, .zToA]
//                    subject.viewDidLoad()
//                    subject.segmentedControl.selectedSegmentIndex = fakeSelectedSegmentIndex
//                    subject.segmentedControlValueChanged(Any.self)
//                }
//                
//                it("calls the view model's with the right index") {
//                    let actual = fakeViewModel.segmentedControlValueChangedCapturedValueParam
//                    let expected = fakeSelectedSegmentIndex
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
//        describe("UITableViewDelegate") {
//            describe("tableView(_:heightForRowAt:)") {
//                it("returns the right height") {
//                    let actual = subject.tableView(subject.tableView, heightForRowAt: IndexPath(row: 0, section: 0))
//                    let expected = fakeViewModel.rowHeight
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//        
////        describe("UITableViewDragDropDelegate") {
////            describe("") {
////
////            }
////
////            describe("") {
////
////            }
////
////            describe("") {
////
////            }
////        }
//        
//        describe("CategorySortStyleViewModelViewControllerDelegate") {
//            describe("categorySortStyleViewModelUpdateTableView(_:)") {
//                
//            }
//            
//            describe("categorySortStyleViewModel(_:updateSegmentedControlIndex:)") {
//                let fakeSelectedSegmentIndex = 1
//                beforeEach {
//                    fakeViewModel.segmentedControlDataSource = [.aToz, .custom, .zToA]
//                    subject.viewDidLoad()
//                    subject.categorySortStyleViewModel(fakeViewModel, updateSegmentedControlIndex: fakeSelectedSegmentIndex)
//                }
//                
//                it("updates the segmented control's selected segment index correctly") {
//                    let actual = subject.segmentedControl.selectedSegmentIndex
//                    let expected = fakeSelectedSegmentIndex
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
//
//class FakeCategorySortStyleViewModel: CategorySortStyleViewModelProtocol {
//    var dataSource: [listMaven.Category] = []
//    
//    var segmentedControlDataSource: [List.CategorySortStyle] = []
//    
//    var selectedSegmentedIndex: Int = 0
//    
//    var rowHeight: CGFloat = 44
//    
//    var delegate: CategorySortStyleViewModelDelegate?
//    
//    var viewControllerDelegate: CategorySortStyleViewModelViewControllerDelegate?
//    
//    var getCategoryNameCapturedIndexPathParam: IndexPath?
//    var getCategoryNameStubReturn: String?
//    
//    func getCategoryName(at indexPath: IndexPath) -> String? {
//        getCategoryNameCapturedIndexPathParam = indexPath
//        return getCategoryNameStubReturn
//    }
//    
//    var getTitleForSegmentCapturedIndexParam: Int?
//    var getTitleForSegmentStubReturn: String?
//    
//    func getTitleForSegment(at index: Int) -> String {
//        getTitleForSegmentCapturedIndexParam = index
//        return getTitleForSegmentStubReturn ?? ""
//        
//    }
//    
//    var segmentedControlValueChangedCapturedValueParam: Int?
//    
//    func segmentedControlValueChanged(_ value: Int) {
//        segmentedControlValueChangedCapturedValueParam = value
//    }
//    
//    var itemRowMovedCapturedSrcIndexPathParam: IndexPath?
//    var itemRowMovedCapturedDestIndexPathParam: IndexPath?
//    
//    func itemRowMoved(from sourceIndexPath: IndexPath, to destIndexPath: IndexPath) {
//        itemRowMovedCapturedSrcIndexPathParam = sourceIndexPath
//        itemRowMovedCapturedDestIndexPathParam = destIndexPath
//    }
//}
