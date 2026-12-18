//<<<<<<< HEAD
//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListDetailsViewControllerSpec: QuickSpec {
//    override func spec() {
//        var subject: TableViewActionButtonViewController!
//        var fakeViewModel: FakeListDetailsViewModel!
//        var fakeControllerPresenter: FakeControllerPresenter!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            let storyboard = UIStoryboard(
//                name: "ListDetailsView",
//                bundle: nil)
//
//            subject = storyboard.instantiateViewController(
//                withIdentifier: "ListDetailsView")
//                as? TableViewActionButtonViewController
//
//            fakeViewModel = FakeListDetailsViewModel()
//            fakeControllerPresenter = FakeControllerPresenter()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//
//            subject.viewModel = fakeViewModel
//            subject.controllerPresenter = fakeControllerPresenter
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//
//            subject.loadViewIfNeeded()
//        }
//
//        describe("viewDidLoad") {
//            describe("setup") {
//                beforeEach {
//                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                    subject.viewDidLoad()
//                }
//                describe("stylizeView") {
//                    describe("dimmerView") {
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
//                            describe("theme") {
//                                context("light") {
//                                    beforeEach {
//                                        fakeMavenTheme.theme = .light
//                                        subject.viewDidLoad()
//                                    }
//
//                                    it("sets the right color") {
//                                        let actual = subject.cardView.layer.shadowColor
//                                        let expected = UIColor.listActionsViewShadow.cgColor
//
//                                        expect(actual) == expected
//                                    }
//
//                                    it("sets the right offset") {
//                                        let actual = subject.cardView.layer.shadowOffset
//                                        let expected = CGSize(width: 0, height: 10)
//
//                                        expect(actual) == expected
//                                    }
//
//                                    it("sets the right radius") {
//                                        let actual = subject.cardView.layer.shadowRadius
//                                        let expected: CGFloat = 33
//
//                                        expect(actual) == expected
//                                    }
//
//                                    it("sets the right opacity") {
//                                        let actual = subject.cardView.layer.shadowOpacity
//                                        let expected: Float = 0.25
//
//                                        expect(actual) == expected
//                                    }
//                                }
//
//                                context("dark") {
//                                    beforeEach {
//                                        fakeMavenTheme.theme = .dark
//                                        subject.viewDidLoad()
//                                    }
//
//                                    it("sets the right opacity") {
//                                        let actual = subject.cardView.layer.shadowOpacity
//                                        let expected: Float = 0
//
//                                        expect(actual) == expected
//                                    }
//                                }
//                            }
//                        }
//                    }
//                }
//
//                describe("label setup") {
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
//                    describe("listNameLabel") {
//                        it("sets the right text on the listNameLabel") {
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
//                    describe("createdDateLabel") {
//                        it("sets the right text on the createdDateLabel") {
//                            let actual = subject.createdDateLabel.text
//                            let expected = fakeViewModel.createdDateText
//
//                            expect(actual) == expected
//                        }
//
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[4]
//                                let expected = MavenColor.labelPrimary
//
//                                expect(actual) == expected
//                            }
//
//                            it("sets the right color") {
//                                let actual = subject.createdDateLabel.textColor.cgColor
//                                let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//
//                    describe("itemCountLabel") {
//                        it("sets the right text on the itemCountLabel") {
//                            let actual = subject.itemCountLabel.text
//                            let expected = fakeViewModel.itemCountText
//
//                            expect(actual) == expected
//                        }
//
//                        describe("text color") {
//                            it("calls the MavenColors' get method with the right case") {
//                                let actual = fakeMavenColors.getCapturedColorParam[5]
//                                let expected = MavenColor.labelPrimary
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
//                }
//            }
//        }
//
////        describe("Callbacks") {
////            describe("closeButtonTapped") {
//=======
////import Quick
////import Nimble
////
////@testable import listMaven
////
////class ListDetailsViewControllerSpec: QuickSpec {
////    override func spec() {
////        var subject: ListDetailsViewController!
////        var fakeViewModel: FakeListDetailsViewModel!
////        var fakeControllerPresenter: FakeControllerPresenter!
////        var fakeMavenTheme: FakeMavenTheme!
////        var fakeMavenColors: FakeMavenColors!
////
////        beforeEach {
////            let storyboard = UIStoryboard(
////                name: "ListDetailsView",
////                bundle: nil)
////
////            subject = storyboard.instantiateViewController(
////                withIdentifier: "ListDetailsView")
////                as? ListDetailsViewController
////
////            fakeViewModel = FakeListDetailsViewModel()
////            fakeControllerPresenter = FakeControllerPresenter()
////            fakeMavenTheme = FakeMavenTheme()
////            fakeMavenColors = FakeMavenColors()
////
////            subject.viewModel = fakeViewModel
////            subject.controllerPresenter = fakeControllerPresenter
////            subject.theme = fakeMavenTheme
////            subject.colors = fakeMavenColors
////
////            subject.loadViewIfNeeded()
////        }
////
////        describe("viewDidLoad") {
////            describe("setup") {
//>>>>>>> master
////                beforeEach {
////                    fakeMavenColors.getStubReturn = ColorFactory.fakeColor
////                    subject.viewDidLoad()
////                }
////                describe("stylizeView") {
////                    describe("dimmerView") {
////                        describe("background color") {
////                            it("calls the MavenColors' get method with the right case") {
////                                let actual = fakeMavenColors.getCapturedColorParam[0]
////                                let expected = MavenColor.dimmerView
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right color") {
////                                let actual = subject.dimmerView.backgroundColor?.cgColor
////                                let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                                expect(actual) == expected
////                            }
////                        }
////                    }
////
////                    describe("card view") {
////                        describe("background color") {
////                            it("calls the MavenColors' get method with the right case") {
////                                let actual = fakeMavenColors.getCapturedColorParam[1]
////                                let expected = MavenColor.cardBackgroundView
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right color") {
////                                let actual = subject.cardView.backgroundColor?.cgColor
////                                let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                                expect(actual) == expected
////                            }
////                        }
////
////                        it("sets the right clipsToBounds") {
////                            let actual = subject.cardView.clipsToBounds
////
////                            expect(actual).to(beTrue())
////                        }
////
////                        it("sets the right masked corners") {
////                            let actual = subject.cardView.layer.maskedCorners
////                            let expected = MaskedCorners.top.rawValue
////
////                            expect(actual) == expected
////                        }
////
////                        it("sets the right cornerRadius") {
////                            let actual = subject.cardView.layer.cornerRadius
////                            let expected: CGFloat = MavenConstants.cornerRadiusDefault
////
////                            expect(actual) == expected
////                        }
////
////                        describe("shadow properties") {
////                            describe("theme") {
////                                context("light") {
////                                    beforeEach {
////                                        fakeMavenTheme.theme = .light
////                                        subject.viewDidLoad()
////                                    }
////
////                                    it("sets the right color") {
////                                        let actual = subject.cardView.layer.shadowColor
////                                        let expected = UIColor.listActionsViewShadow.cgColor
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("sets the right offset") {
////                                        let actual = subject.cardView.layer.shadowOffset
////                                        let expected = CGSize(width: 0, height: 10)
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("sets the right radius") {
////                                        let actual = subject.cardView.layer.shadowRadius
////                                        let expected: CGFloat = 33
////
////                                        expect(actual) == expected
////                                    }
////
////                                    it("sets the right opacity") {
////                                        let actual = subject.cardView.layer.shadowOpacity
////                                        let expected: Float = 0.25
////
////                                        expect(actual) == expected
////                                    }
////                                }
////
////                                context("dark") {
////                                    beforeEach {
////                                        fakeMavenTheme.theme = .dark
////                                        subject.viewDidLoad()
////                                    }
////
////                                    it("sets the right opacity") {
////                                        let actual = subject.cardView.layer.shadowOpacity
////                                        let expected: Float = 0
////
////                                        expect(actual) == expected
////                                    }
////                                }
////                            }
////                        }
////                    }
////                }
////
////                describe("label setup") {
////                    describe("titleLabel") {
////                        describe("text color") {
////                            it("calls the MavenColors' get method with the right case") {
////                                let actual = fakeMavenColors.getCapturedColorParam[2]
////                                let expected = MavenColor.labelPrimary
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right color") {
////                                let actual = subject.titleLabel.textColor.cgColor
////                                let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                                expect(actual) == expected
////                            }
////                        }
////                    }
////
////                    describe("listNameLabel") {
////                        it("sets the right text on the listNameLabel") {
////                            let actual = subject.listNameLabel.text
////                            let expected = fakeViewModel.listNameText
////
////                            expect(actual) == expected
////                        }
////
////                        describe("text color") {
////                            it("calls the MavenColors' get method with the right case") {
////                                let actual = fakeMavenColors.getCapturedColorParam[3]
////                                let expected = MavenColor.labelPrimary
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right color") {
////                                let actual = subject.listNameLabel.textColor.cgColor
////                                let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                                expect(actual) == expected
////                            }
////                        }
////                    }
////
////                    describe("createdDateLabel") {
////                        it("sets the right text on the createdDateLabel") {
////                            let actual = subject.createdDateLabel.text
////                            let expected = fakeViewModel.createdDateText
////
////                            expect(actual) == expected
////                        }
////
////                        describe("text color") {
////                            it("calls the MavenColors' get method with the right case") {
////                                let actual = fakeMavenColors.getCapturedColorParam[4]
////                                let expected = MavenColor.labelPrimary
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right color") {
////                                let actual = subject.createdDateLabel.textColor.cgColor
////                                let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                                expect(actual) == expected
////                            }
////                        }
////                    }
////
////                    describe("itemCountLabel") {
////                        it("sets the right text on the itemCountLabel") {
////                            let actual = subject.itemCountLabel.text
////                            let expected = fakeViewModel.itemCountText
////
////                            expect(actual) == expected
////                        }
////
////                        describe("text color") {
////                            it("calls the MavenColors' get method with the right case") {
////                                let actual = fakeMavenColors.getCapturedColorParam[5]
////                                let expected = MavenColor.labelPrimary
////
////                                expect(actual) == expected
////                            }
////
////                            it("sets the right color") {
////                                let actual = subject.itemCountLabel.textColor.cgColor
////                                let expected = fakeMavenColors.getStubReturn?.cgColor
////
////                                expect(actual) == expected
////                            }
////                        }
////                    }
////                }
////            }
////        }
////
//////        describe("Callbacks") {
//////            describe("closeButtonTapped") {
//////                beforeEach {
//////                    subject.closeButtonTapped(Any.self)
//////                }
//////
//////                it("calls the controller presenter's dismiss method") {
//////                    let actual = fakeControllerPresenter.dismissCalled
//////
//////                    expect(actual).to(beTrue())
//////                }
//////            }
//////
//////            describe("blurEffectBackgroundTapped") {
//////                beforeEach {
//////                    subject.blurEffectBackgroundTapped()
//////                }
//////
//////                it("calls the controller presenter's dismiss method") {
//////                    let actual = fakeControllerPresenter.dismissCalled
//////
//////                    expect(actual).to(beTrue())
//////                }
//////            }
//////        }
////    }
////}
////
////class FakeListDetailsViewModel: ListDetailsViewModelProtocol {
////    var listNameText: String = "fakeListNameText"
////
////    var createdDateText: String = "fakeCreatedDateText"
////
////    var itemCountText: String = "fakeListIdText"
////}
