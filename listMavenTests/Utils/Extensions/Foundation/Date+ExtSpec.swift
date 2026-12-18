import Quick
import Nimble
import Foundation

@testable import listMaven

class DateExtensionSpec: QuickSpec {
    override func spec() {
        
        describe("Public properties") {
            describe("formatToMediumDateStyle") {
                let fakeDate = DateFactory.stubDate(DateComponents(year: 2020, month: 1, day: 12))
                
                it("returns the right string") {
                    let actual = fakeDate.formatToMediumDateStyle
                    let expected = "Jan 12, 2020"
                    
                    expect(actual) == expected
                }
            }
        }

        describe("Public methods") {
            describe("format(_:)") {
                context("iso") {
                    let fakeYear = 2021
                    let fakeMonth = 12
                    let fakeDay = 12
                    var fakeDate: Date!
                    beforeEach {
                        let fakeComponents = DateComponents(year: fakeYear, month: fakeMonth, day: fakeDay)
                        fakeDate = DateFactory.stubDate(fakeComponents)
                    }
                    
                    it("returns the right string") {
                        let actual = fakeDate.format(.iso)
                        let expected = "\(fakeYear)-\(fakeMonth)-\(fakeDay)"
                        
                        expect(actual) == expected
                    }
                }
                
                // TODO: timeZone is tough to nail down. Am I also testing 3rd party functionality here?
//                context("isoFull") {
//                    let timeZone = TimeZone.current
//                    let fakeYear = 2021
//                    let fakeMonth = 12
//                    let fakeDay = 12
//                    let fakeHour = 11
//                    let fakeMinute = 40
//                    let fakeSecond = 50
//                    var fakeDate: Date!
//                    beforeEach {
//                        let fakeComponents = DateComponents(timeZone: timeZone, year: fakeYear, month: fakeMonth, day: fakeDay, hour: fakeHour, minute: fakeMinute, second: fakeSecond)
//                        fakeDate = DateFactory.stubDate(fakeComponents)
//                    }
//
//                    it("returns the right string") {
//                        let actual = fakeDate.format(.isoFull)
//                        let expected = "\(fakeYear)-\(fakeMonth)-\(fakeDay)T\(fakeHour):\(fakeMinute):\(fakeSecond)-\(timeZone)"
//
//                        expect(actual) == expected
//                    }
//                }
            }

            describe("isLongerThan(minutes:)") {
                let fiveMinutesAgo = Calendar.current.date(byAdding: .minute, value: -5, to: Date())
                context("is longer than") {
                    it("returns true") {
                        let actual = fiveMinutesAgo?.isLongerThan(minutes: 4)
                        
                        expect(actual).to(beTrue())
                    }
                }
                context("not longer than") {
                    it("returns false") {
                        let actual = fiveMinutesAgo?.isLongerThan(minutes: 6)
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("isLongerThan(weeks:)") {
                let twoWeeksAgo = Calendar.current.date(byAdding: .day, value: -14, to: DateFactory.stubCurrentDate())
                context("is longer than") {
                    it("returns true") {
                        let actual = twoWeeksAgo?.isLongerThan(weeks: 1)
                        
                        expect(actual).to(beTrue())
                    }
                }
                context("not longer than") {
                    it("returns false") {
                        let actual = twoWeeksAgo?.isLongerThan(weeks: 3)
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
            
            describe("soonerThan(_:)") {
                context("is sooner than") {
                    let fakeDate = DateFactory.stubCurrentDate()
                    let fakeDate2 = fakeDate - 5
                    
                    it("returns true") {
                        let actual = fakeDate.soonerThan(fakeDate2)
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("is not sooner than") {
                    let fakeDate = DateFactory.stubCurrentDate()
                    let fakeDate2 = fakeDate + 5
                    
                    it("returns false") {
                        let actual = fakeDate.soonerThan(fakeDate2)
                        
                        expect(actual).to(beFalse())
                    }
                }
            }
        }
    }
}
