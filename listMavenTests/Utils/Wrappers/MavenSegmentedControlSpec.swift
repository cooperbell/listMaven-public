import Quick
import Nimble

@testable import listMaven

class MavenSegmentedControlSpec: QuickSpec {
    override func spec() {
        var subject: MavenSegmentedControl!
        var fakeMavenColors: FakeMavenColors!
        
        beforeEach {
            subject = MavenSegmentedControl()
            fakeMavenColors = FakeMavenColors()
            
            subject.colors = fakeMavenColors
        }
        
        describe("layoutSubviews()") {
            beforeEach {
                fakeMavenColors.getStubReturn = ColorFactory.fakeColor
                subject.layoutSubviews()
            }
            
            describe("subview styling") {
                describe("background") {
                    it("sets the right corner radius") {
                        let actual = subject.layer.cornerRadius
                        let expected: CGFloat = 15
                        
                        expect(actual) == expected
                    }
                    describe("background color") {
                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[0]
                            let expected = MavenColor.segmentedControlBackground
                            
                            expect(actual) == expected
                        }
                        
                        it("sets the right color") {
                            let actual = subject.backgroundColor?.cgColor
                            let expected = fakeMavenColors.getStubReturn?.cgColor
                            
                            expect(actual) == expected
                        }
                    }
                    
                    describe("setTitleTextAttributes") {
                        it("sets the right attributes") {
                            let actual = subject.titleTextAttributes(for: .normal)
                            let expected: [NSAttributedString.Key: Any]? = [
                                .font: UIFont(name: MavenFonts.latoMedium.rawValue, size: 14)!,
                                .foregroundColor: fakeMavenColors.getStubReturn as Any
                            ]
                            
                            expect(actual?[.font] as? UIFont) == expected?[.font] as? UIFont
                            expect(actual?[.foregroundColor] as? UIColor) == expected?[.foregroundColor] as? UIColor
                        }

                        it("calls the MavenColors' get method with the right case") {
                            let actual = fakeMavenColors.getCapturedColorParam[1]
                            let expected = MavenColor.labelPrimary
                            
                            expect(actual) == expected
                        }
                    }
                }
                
                // for some reason the subject doesn't have any subviews
//                describe("foreground") {
//                    var actualForegroundImageView: UIImageView!
//                    beforeEach {
//                        actualForegroundImageView = subject.subviews[subject.numberOfSegments] as? UIImageView
//                    }
//
//                    it("sets the right insets on bounds") {
//
//                    }
//
//                    it("sets the right image") {
//                        let actual = actualForegroundImageView.image?.pngData()
//                        let expected = UIImage(color: .white)?.pngData()
//
//                        expect(actual) == expected
//                    }
//
//                    it("sets the right boolean for masksToBounds") {
//
//                    }
//
//                    it("sets the right corner radius") {
//
//                    }
//                }
            }
        }
    }
}
