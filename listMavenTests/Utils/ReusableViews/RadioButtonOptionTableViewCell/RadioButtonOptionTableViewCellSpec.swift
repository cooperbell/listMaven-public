//import Quick
//import Nimble
//
//@testable import listMaven
//
//class RadioButtonOptionTableViewCellSpec: QuickSpec {
//    override func spec() {
//        var subject: RadioButtonOptionTableViewCell!
//        var fakeViewModel: FakeRadioButtonOptionTableViewCellViewModel!
//        var fakeMavenColors: FakeMavenColors!
//
//        beforeEach {
//            subject = RadioButtonOptionTableViewCell.newInstance()
//            fakeViewModel = FakeRadioButtonOptionTableViewCellViewModel()
//            fakeMavenColors = FakeMavenColors()
//        }
//
//        describe("awakeFromNib") {
//            it("sets the right selection style") {
//                let actual = subject.selectionStyle
//                let expected = UITableViewCell.SelectionStyle.none
//
//                expect(actual) == expected
//            }
//            
//            describe("view styling") {
//                describe("radioButtonBorderView") {
//                    it("sets the right backgroundColor") {
//                        let actual = subject.radioButtonBorderView.backgroundColor?.cgColor
//                        let expected = UIColor.clear.cgColor
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right borderWidth") {
//                        let actual = subject.radioButtonBorderView.layer.borderWidth
//                        let expected: CGFloat = 2
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right cornerRadius") {
//                        let actual = subject.radioButtonBorderView.layer.cornerRadius
//                        let expected: CGFloat = 11
//
//                        expect(actual) == expected
//                    }
//                }
//
//                describe("radioButtonFillerView") {
//                    it("sets the right cornerRadius") {
//                        let actual = subject.radioButtonFillerView.layer.cornerRadius
//                        let expected: CGFloat = 5
//
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//
//        describe("setCellUI") {
//            beforeEach {
//                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                subject.colors = fakeMavenColors
//                subject.viewModel = fakeViewModel
//            }
//
//            describe("subviewSetup") {
//                describe("optionNameLabel") {
//                    it("sets the right text") {
//                        let actual = subject.optionNameLabel.text
//                        let expected = fakeViewModel.optionTitle
//
//                        expect(actual) == expected
//                    }
//
//                    describe("text color") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[0]
//                            let expected = MavenColor.labelPrimary
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.optionNameLabel.textColor.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//                
//                describe("radioButtonView") {
//                    describe("radioButtonBorderView borderColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[1]
//                            let expected = MavenColor.labelPrimary
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.radioButtonBorderView.layer.borderColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//                    
//                    describe("radioButtonFillerView backgroundColor") {
//                        it("calls the MavenColors' get method with the right case") {
//                            let actual = fakeMavenColors.getCapturedColorParam[2]
//                            let expected = MavenColor.labelPrimary
//
//                            expect(actual) == expected
//                        }
//
//                        it("sets the right color") {
//                            let actual = subject.radioButtonFillerView.backgroundColor?.cgColor
//                            let expected = fakeMavenColors.getStubReturn?.cgColor
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//    }
//}
//
//class FakeRadioButtonOptionTableViewCellViewModel: RadioButtonOptionTableViewCellViewModelProtocol {
//    var optionTitle: String = "fakeOptionTitle"
//
//    var fillRadioButton: Bool = false
//}
