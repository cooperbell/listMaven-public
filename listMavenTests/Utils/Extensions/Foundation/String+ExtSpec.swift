import Quick
import Nimble
import Foundation

@testable import listMaven

class StringExtensionSpec: QuickSpec {
    override func spec() {
        describe("properties") {
            describe("addStrikeThrough") {
                let attrString = "hello".addStrikeThrough
                it("applies a strikethough attribute") {
                    let attributes = attrString.attributes(at: 0, effectiveRange: nil)
                    
                    expect(attributes.contains { $0.key == .strikethroughStyle }).to(beTrue())
                }
            }
            
            describe("underlined") {
                let attrString = "hello".underlined
                it("applies an underline attribute") {
                    let attributes = attrString.attributes(at: 0, effectiveRange: nil)
                    
                    expect(attributes.contains { $0.key == .underlineStyle }).to(beTrue())
                }
            }
            
            describe("sanitized") {
                let fakeString = " fakeString  "
                it("lowercases and removes whitespaces") {
                    let actual = fakeString.sanitized
                    let expected = "fakestring"
                    
                    expect(actual) == expected
                }
            }

            describe("asInt") {
                context("commas in string") {
                    let fakeString = "123"
                    it("returns the right int") {
                        let actual = fakeString.asInt
                        let expected: Int = 123
                        
                        expect(actual) == expected
                    }
                }
                
                context("no commas in string") {
                    let fakeString = "1,23"
                    it("returns the right int") {
                        let actual = fakeString.asInt
                        let expected: Int = 123
                        
                        expect(actual) == expected
                    }
                }
                
                context("not a convertible number") {
                    let fakeString = "abc"
                    it("returns nil") {
                        let actual = fakeString.asInt
                        
                        expect(actual).to(beNil())
                    }
                }
            }
            
            describe("asData") {
                context("valid hex string") {
                    it("returns the right data") {
//                        "6276786e9a01000050010000e0217b226974656d73223a5b7b22636865636b6564223a66616c73652c227175616e74697479223a332c2263726561746564440005e00a223a3633333033343335362e33393532353439372c226e6f74650048eb224865726520697320612008124019228033616de92241707269636f74730012e475756964f3e01746333232303538442d313344432d344430392d413945322d423637383946314637453534227d5d3042e4487976650851388bfbea302e31303236363439353060e01443443635333230452d423039312d343844362d394131392d364333303042324438424433004fe56c697374490105e54f726465720109ee2244353135334444442d383645450098e533432d414600a2ee424531383931303338443942222c38bff00c00be40a863ec676f7279536f72745374796c08cbe461546f7a387bf1381bf2e8637573746f6d227d060000000000000062767824".asData
                    }
                }
                
                context("invalid hex string") {
                    
                }
            }
            
            describe("splitIntoWords") {
                let string = "Here is a string"
                
                it("returns the right array") {
                    let actual = string.splitIntoWords
                    let expected = ["Here", "is", "a", "string"]
                    
                    expect(actual) == expected
                }
            }
        }

        describe("methods") {
            describe("regexGetFirstMatch(pattern:") {
                context("finds a match") {
                    let fakePattern = "(?<=\\/Documents).*"
                    let fakeSuffixPath = "fakeSuffix"
                    let fakeString = "/Documents/\(fakeSuffixPath)"
                    
                    it("correctly gets the first match") {
                        let actual = fakeString.regexGetFirstMatch(pattern: fakePattern)
                        let expected = "/\(fakeSuffixPath)"
                        
                        expect(actual) == expected
                    }
                }
                context("does not find a match") {
                    let fakePattern = "(?<=\\/Documents).*"
                    let fakeSuffixPath = "fakeSuffix"
                    let fakeString = "/\(fakeSuffixPath)"
                    
                    it("correctly gets the first match") {
                        let actual = fakeString.regexGetFirstMatch(pattern: fakePattern)
                        
                        expect(actual).to(beNil())
                    }
                }
            }
            
            describe("containsWord(_:)") {
                context("just the word") {
                    let string = "Here is a string"
                    context("there is a word match") {
                        it("returns the right boolean") {
                            let actual = string.containsWord("string")
                            
                            expect(actual).to(beTrue())
                        }
                    }
                    
                    context("there is not a word match") {
                        it("returns the right boolean") {
                            let actual = string.containsWord("fake")
                            
                            expect(actual).to(beFalse())
                        }
                    }
                }
                
                context("plural form of word") {
                    let string = "Here is a strings"
                    context("there is a word match") {
                        it("returns the right boolean") {
                            let actual = string.containsWord("string")
                            
                            expect(actual).to(beTrue())
                        }
                    }
                    
                    context("there is not a word match") {
                        it("returns the right boolean") {
                            let actual = string.containsWord("fake")
                            
                            expect(actual).to(beFalse())
                        }
                    }
                }
            }

            describe("containsRootSubstring") {
                context("substring is a root of the full string") {
                    let fakeStr = "Beans"
                    let fakeSubStr = "Be"
                    
                    it("returns the right bool") {
                        let actual = fakeStr.containsRootSubstring(fakeSubStr)
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("substring is not a root of the full string") {
                    let fakeStr = "Beans"
                    let fakeSubStr = "Ba"
                    
                    it("returns the right bool") {
                        let actual = fakeStr.containsRootSubstring(fakeSubStr)
                        
                        expect(actual).to(beFalse())
                    }
                }
                
                context("ignore exact matching") {
                    context("true") {
                        let fakeStr = "Beans"
                        
                        it("returns the right bool") {
                            let actual = fakeStr.containsRootSubstring(fakeStr, ignoreExactMatch: true)
                            
                            expect(actual).to(beFalse())
                        }
                    }
                    context("false") {
                        let fakeStr = "Beans"
                        
                        it("returns the right bool") {
                            let actual = fakeStr.containsRootSubstring(fakeStr, ignoreExactMatch: false)
                            
                            expect(actual).to(beTrue())
                        }
                    }
                }
            }

            describe("convertToDate(format:") {
                context("iso") {
                    let fakeDate = DateFactory.stubDate(DateComponents(year: 2020, month: 12, day: 12))
                    let fakeFormattedDate = fakeDate.format(.iso)
                    it("correctly converts") {
                        let actual = fakeFormattedDate.convertToDate(format: .iso)
                        let expected = fakeDate
                        
                        expect(actual) == expected
                    }
                }
                
                context("isoFull") {
                    let fakeDate = DateFactory.stubDate(DateComponents(year: 2020, month: 12, day: 12, hour: 5, minute: 12, second: 13))
                    let fakeFormattedDate = fakeDate.format(.isoFull)
                    it("correctly converts") {
                        let actual = fakeFormattedDate.convertToDate(format: .isoFull)
                        let expected = fakeDate
                        
                        expect(actual) == expected
                    }
                }
            }
            
            describe("Static") {
                describe("compareAccordingToOrder") {
                    let sortOrder = ["A", "B"]
                    let case0 = "B"
                    let case1 = "A"
                    
                    it("returns the right bool") {
                        let actual = String.compareAccordingToOrder(sortOrder, case0: case0, case1: case1)
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
        }
    }
}
