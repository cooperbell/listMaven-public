//import Quick
//import Nimble
//
//@testable import listMaven
//
//class TitleButtonTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: TitleButtonTableViewCell!
//        var fakeViewModel: FakeTitleButtonTableViewCellViewModel!
//        var fakeDelegate: FakeLeftJustifiedTitleTableViewCellDelegate!
//        var fakeMavenTheme: FakeMavenTheme!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            subject = TitleButtonTableViewCell.newInstance()
//            fakeViewModel = FakeTitleButtonTableViewCellViewModel()
//            fakeDelegate = FakeLeftJustifiedTitleTableViewCellDelegate()
//            fakeMavenTheme = FakeMavenTheme()
//            fakeMavenColors = FakeMavenColors()
//
//            subject.theme = fakeMavenTheme
//            subject.colors = fakeMavenColors
//        }
//
//        // MARK: - Outlets
//
//        describe("setCellUI") {
//            let fakeSelectionStyle: UITableViewCell.SelectionStyle = .none
//            beforeEach {
//                fakeViewModel.selectionStyle = fakeSelectionStyle
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.viewModel = fakeViewModel
//            }
//
//            it("sets the right selection style") {
//                let actual = subject.selectionStyle
//                let expected = fakeSelectionStyle
//
//                expect(actual) == expected
//            }
//
//            describe("setupBackgroundView") {
//                beforeEach {
//                    subject.viewModel = fakeViewModel
//                }
//
//                describe("background color") {
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.backgroundSecondary
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right color") {
//                        let actual = subject.cellBackgroundView.backgroundColor?.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                        expect(actual) == expected
//                    }
//                }
//
//                describe("shadow properties") {
//                    it("sets the right color") {
//                        let actual = subject.cellBackgroundView.layer.shadowColor
//                        let expected = UIColor.shadowGray2.cgColor
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right radius") {
//                        let actual = subject.cellBackgroundView.layer.shadowRadius
//                        let expected: CGFloat = 6
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right opacity") {
//                        let actual = subject.cellBackgroundView.layer.shadowOpacity
//                        let expected: Float = 1
//
//                        expect(actual) == expected
//                    }
//                }
//
//                describe("masked corners") {
//                    context("top") {
//                        beforeEach {
//                            fakeViewModel.maskedCorners = .top
//                            subject.viewModel = fakeViewModel
//                        }
//
//                        it("sets the right corner radius") {
//                            let actual = subject.cellBackgroundView.layer.cornerRadius
//                            let expected: CGFloat = MavenConstants.cornerRadiusDefault
//
//                            expect(actual) == expected
//                        }
//
//                        it("masks the right corners") {
//                            let actual = subject.cellBackgroundView.layer.maskedCorners
//                            let expected = MaskedCorners.top.rawValue
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewBottomConstraint") {
//                            let actual = subject.cellBackgroundViewBottomConstraint.constant
//                            let expected: CGFloat = 0
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewTopConstraint") {
//                            let actual = subject.cellBackgroundViewTopConstraint.constant
//                            let expected: CGFloat = 6
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("bottom") {
//                        beforeEach {
//                            fakeViewModel.maskedCorners = .bottom
//                            subject.viewModel = fakeViewModel
//                        }
//
//                        it("sets the right corner radius") {
//                            let actual = subject.cellBackgroundView.layer.cornerRadius
//                            let expected: CGFloat = MavenConstants.cornerRadiusDefault
//
//                            expect(actual) == expected
//                        }
//
//                        it("masks the right corners") {
//                            let actual = subject.cellBackgroundView.layer.maskedCorners
//                            let expected = MaskedCorners.bottom.rawValue
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewBottomConstraint") {
//                            let actual = subject.cellBackgroundViewBottomConstraint.constant
//                            let expected: CGFloat = 6
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewTopConstraint") {
//                            let actual = subject.cellBackgroundViewTopConstraint.constant
//                            let expected: CGFloat = 0
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("all") {
//                        beforeEach {
//                            fakeViewModel.maskedCorners = .all
//                            subject.viewModel = fakeViewModel
//                        }
//
//                        it("sets the right corner radius") {
//                            let actual = subject.cellBackgroundView.layer.cornerRadius
//                            let expected: CGFloat = MavenConstants.cornerRadiusDefault
//
//                            expect(actual) == expected
//                        }
//
//                        it("masks the right corners") {
//                            let actual = subject.cellBackgroundView.layer.maskedCorners
//                            let expected = MaskedCorners.all.rawValue
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewBottomConstraint") {
//                            let actual = subject.cellBackgroundViewBottomConstraint.constant
//                            let expected: CGFloat = 6
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewTopConstraint") {
//                            let actual = subject.cellBackgroundViewTopConstraint.constant
//                            let expected: CGFloat = 6
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("none") {
//                        beforeEach {
//                            fakeViewModel.maskedCorners = nil
//                            subject.viewModel = fakeViewModel
//                        }
//
//                        it("sets the right corner radius") {
//                            let actual = subject.cellBackgroundView.layer.cornerRadius
//                            let expected: CGFloat = MavenConstants.cornerRadiusDefault
//
//                            expect(actual) == expected
//                        }
//
//                        it("doesn't mask any corners") {
//                            let actual = subject.cellBackgroundView.layer.maskedCorners
//                            let expected: CACornerMask = []
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewBottomConstraint") {
//                            let actual = subject.cellBackgroundViewBottomConstraint.constant
//                            let expected: CGFloat = 0
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right cellBackgroundViewTopConstraint") {
//                            let actual = subject.cellBackgroundViewTopConstraint.constant
//                            let expected: CGFloat = 0
//
//                            expect(actual) == expected
//                        }
//
//                    }
//                }
//            }
//
//            describe("titleLabel") {
//                let fakeTitleText = "fakeTitleText"
//                let fakeTitleTextColor = UIColor.white
//                let fakeTitleFont = UIFont(name: "Lato-Regular", size: 12)
//                beforeEach {
//                    fakeViewModel.titleText = fakeTitleText
//                    fakeViewModel.titleTextColor = fakeTitleTextColor
//                    fakeViewModel.titleFont = fakeTitleFont
//                    subject.viewModel = fakeViewModel
//                }
//
//                it("has the right text") {
//                    let actual = subject.titleLabel.text
//                    let expected = fakeTitleText
//
//                    expect(actual) == expected
//                }
//
//                it("has the right text color") {
//                    let actual = subject.titleLabel.textColor.cgColor
//                    let expected = fakeTitleTextColor.cgColor
//
//                    expect(actual) == expected
//                }
//
//                it("has the right font") {
//                    let actual = subject.titleLabel.font
//                    let expected = fakeTitleFont
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("bottomSeparatorView") {
//                describe("background color") {
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[1]
//                        let expected = MavenColor.separator
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right color") {
//                        let actual = subject.bottomSeparatorView.backgroundColor?.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                        expect(actual) == expected
//                    }
//                }
//
//                describe("isHidden property") {
//                    describe("viewModel's showBottomSeparator property value") {
//                        context("true") {
//                            let showBottomSeparator = true
//                            beforeEach {
//                                fakeViewModel.showBottomSeparator = showBottomSeparator
//                                subject.viewModel = fakeViewModel
//                            }
//                            it("does not hide the view") {
//                                let actual = subject.bottomSeparatorView.isHidden
//                                let expected = !showBottomSeparator
//
//                                expect(actual) == expected
//                            }
//                        }
//
//                        context("false") {
//                            let showBottomSeparator = false
//                            beforeEach {
//                                fakeViewModel.showBottomSeparator = showBottomSeparator
//                                subject.viewModel = fakeViewModel
//                            }
//                            it("hides the view") {
//                                let actual = subject.bottomSeparatorView.isHidden
//                                let expected = !showBottomSeparator
//
//                                expect(actual) == expected
//                            }
//                        }
//                    }
//                }
//            }
//
//            describe("rightButton") {
//                context("show right button") {
//                    beforeEach {
//                        fakeViewModel.rightButtonImageName = .copy
//                        fakeViewModel.rightButtonImageHighlightedName = .copy
//                        subject.viewModel = fakeViewModel
//                    }
//                    it("does not hide the view") {
//                        let actual = subject.rightButton.isHidden
//
//                        expect(actual).to(beFalse())
//                    }
//
//                    it("sets the right image for normal state") {
//                        let actual = subject.rightButton.image(for: .normal)?.pngData()
//                        let expected = fakeRightButtonImage?.pngData()
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right image for highlighted state") {
//                        let actual = subject.rightButton.image(for: .highlighted)?.pngData()
//                        let expected = fakeRightButtonImage?.pngData()
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right image") {
//                        let actual = subject.rightButton.image(for: .normal)?.pngData()
//                        let expected = fakeRightButtonImageHighlighted?.pngData()
//
//                        expect(actual) == expected
//                    }
//
//                    it("enables user interaction") {
//                        let actual = subject.isUserInteractionEnabled
//
//                        expect(actual).to(beTrue())
//                    }
//                }
//
//                context("do not show right button") {
//                    beforeEach {
//                        fakeViewModel.rightButtonImage = nil
//                        subject.viewModel = fakeViewModel
//                    }
//                    it("hides the button") {
//                        let actual = subject.rightButton.isHidden
//
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//        }
//
//        // MARK: - LeftJustifiedTitleTableViewCellDelegate
//
//        describe("LeftJustifiedTitleTableViewCellDelegate") {
//            describe("leftJustifiedTitleTableViewCellRightButtonTapped") {
//                beforeEach {
//                    fakeViewModel.rightButtonImage = UIImage(named: "testImage")
//                    subject.viewModel = fakeViewModel
//                    subject.delegate = fakeDelegate
//                    fakeDelegate.leftJustifiedTitleTableViewCellRightButtonTappedCalled = false
//
//                    subject.rightButtonTapped((Any).self)
//                }
//                it("calls the delegate method") {
//                    let actual = fakeDelegate.leftJustifiedTitleTableViewCellRightButtonTappedCalled
//
//                    expect(actual).to(beTrue())
//                }
//            }
//        }
//    }
//}
//
//class FakeTitleButtonTableViewCellViewModel: TitleButtonTableViewCellViewModelProtocol {
//    var hideSubtitle: Bool = false
//
//    var titleText: String = ""
//
//    var titleTextColor: UIColor = .black
//
//    var titleFont: UIFont?
//
//    var subtitleText: String?
//
//    var subtitleTextColor: UIColor?
//
//    var subtitleFont: UIFont?
//
//    var selectionStyle: UITableViewCell.SelectionStyle = .none
//
//    var maskedCorners: MaskedCorners? = .all
//
//    var showBottomSeparator: Bool = true
//
//    var rightButtonUserInteractionEnabled: Bool = true
//
//    var rightButtonImageName: listMaven.ImageName?
//
//    var rightButtonImageHighlightedName: listMaven.ImageName?
//
//    var tag: Int?
//}
//
//class FakeLeftJustifiedTitleTableViewCellDelegate: LeftJustifiedTitleTableViewCellDelegate {
//    var leftJustifiedTitleTableViewCellRightButtonTappedCalled = false
//    func leftJustifiedTitleTableViewCellRightButtonTapped(
//        _ leftJustifiedTitleTableViewCell: TitleButtonTableViewCell
//    ) {
//        leftJustifiedTitleTableViewCellRightButtonTappedCalled = true
//    }
//}
