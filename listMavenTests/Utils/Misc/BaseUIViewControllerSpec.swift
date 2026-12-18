import Quick
import Nimble

@testable import listMaven

class BaseUIViewControllerSpec: QuickSpec {
    override func spec() {
        var subject: BaseUIViewController!
        var fakeMavenTheme: FakeMavenTheme!
        
        beforeEach {
            subject = BaseUIViewController()
            fakeMavenTheme = FakeMavenTheme()
            
            subject.theme = fakeMavenTheme
        }
        
        describe("Public properties") {
            describe("overridden") {
                describe("preferredStatusBarStyle") {
                    describe("theme") {
                        context("light") {
                            beforeEach {
                                fakeMavenTheme.stubIsLight = true
                            }
                            
                            it("returns the right value") {
                                let actual = subject.preferredStatusBarStyle
                                let expected = UIStatusBarStyle.darkContent
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("dark") {
                            beforeEach {
                                fakeMavenTheme.stubIsLight = false
                            }
                            
                            it("returns the right value") {
                                let actual = subject.preferredStatusBarStyle
                                let expected = UIStatusBarStyle.lightContent
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
            }
        }
    }
}
