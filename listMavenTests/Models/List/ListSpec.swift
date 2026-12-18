import Quick
import Nimble

@testable import listMaven

class ListSpec: QuickSpec {
    override func spec() {
        // MARK: - ItemSortStyle
        
        describe("Enums") {
            describe("ItemSortStyle") {
                describe("Properties") {
                    describe("toString") {
                        context("alphabetical") {
                            it("returns the right string") {
                                let actual = List.ItemSortStyle.alphabetical.toString
                                let expected = "Alphabetical"
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("dateCreated") {
                            it("returns the right string") {
                                let actual = List.ItemSortStyle.dateCreated.toString
                                let expected = "Date Created"
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("custom") {
                            it("returns the right string") {
                                let actual = List.ItemSortStyle.custom.toString
                                let expected = "Custom"
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
            }
            
            describe("CategorySortStyle") {
                describe("Properties") {
                    describe("toString") {
                        context("aToz") {
                            it("returns the right string") {
                                let actual = List.CategorySortStyle.aToz.toString
                                let expected = "A - Z"
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("zToA") {
                            it("returns the right string") {
                                let actual = List.CategorySortStyle.zToA.toString
                                let expected = "Z - A"
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("custom") {
                            it("returns the right string") {
                                let actual = List.CategorySortStyle.custom.toString
                                let expected = "Custom"
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
            }
        }
    }
}
