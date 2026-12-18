import Quick
import Nimble

@testable import listMaven

class MaskedCornersSpec: QuickSpec {
    override func spec() {
        describe("properties") {
            describe("rawValue") {
                describe("cases") {
                    context("top") {
                        it("returns the right option set") {
                            let actual = MaskedCorners.top.rawValue
                            let expected: CACornerMask = [
                                .layerMinXMinYCorner,
                                .layerMaxXMinYCorner
                            ]
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("bottom") {
                        it("returns the right option set") {
                            let actual = MaskedCorners.bottom.rawValue
                            let expected: CACornerMask = [
                                .layerMinXMaxYCorner,
                                .layerMaxXMaxYCorner
                            ]
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("all") {
                        it("returns the right option set") {
                            let actual = MaskedCorners.all.rawValue
                            let expected: CACornerMask = [
                                .layerMinXMinYCorner,
                                .layerMaxXMinYCorner,
                                .layerMinXMaxYCorner,
                                .layerMaxXMaxYCorner
                            ]
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
        }
    }
}
