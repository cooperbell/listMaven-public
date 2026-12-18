import Quick
import Nimble

@testable import listMaven

class AboutViewModelSpec: QuickSpec {
    override func spec() {
        var subject: AboutViewModelProtocol!
        var fakeMavenTheme: FakeMavenTheme!
        
        beforeEach {
            fakeMavenTheme = FakeMavenTheme()
        }
        
        describe("public properties") {
            describe("titleText") {
                beforeEach {
                    subject = AboutViewModel()
                }
                
                it("returns the right string") {
                    let actual = subject.titleText
                    let expected = "About"
                    
                    expect(actual) == expected
                }
            }
            
            describe("closeButtonImageNormal") {
                describe("theme") {
                    context("light") {
                        beforeEach {
                            fakeMavenTheme.stubIsLight = true
                            subject = AboutViewModel()
                            subject.theme = fakeMavenTheme
                        }

                        it("returns the right ImageName") {
                            let actual = subject.closeButtonImageNormal
                            let expected = MavenImage.ImageName3.arrowLeftDark
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("dark") {
                        beforeEach {
                            fakeMavenTheme.stubIsLight = false
                            subject = AboutViewModel()
                            subject.theme = fakeMavenTheme
                        }

                        it("returns the right ImageName") {
                            let actual = subject.closeButtonImageNormal
                            let expected = MavenImage.ImageName3.arrowLeftWhite
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("closeButtonImageHighlighted") {
                describe("theme") {
                    context("light") {
                        beforeEach {
                            fakeMavenTheme.stubIsLight = true
                            subject = AboutViewModel()
                            subject.theme = fakeMavenTheme
                        }

                        it("returns the right ImageName") {
                            let actual = subject.closeButtonImageHighlighted
                            let expected = MavenImage.ImageName3.arrowLeftHighlighted
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("dark") {
                        beforeEach {
                            fakeMavenTheme.stubIsLight = false
                            subject = AboutViewModel()
                            subject.theme = fakeMavenTheme
                        }

                        it("returns the right ImageName") {
                            let actual = subject.closeButtonImageHighlighted
                            let expected = MavenImage.ImageName3.arrowLeftHighlighted
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("heroImage") {
                describe("theme") {
                    context("light") {
                        beforeEach {
                            fakeMavenTheme.stubIsLight = true
                            subject = AboutViewModel()
                            subject.theme = fakeMavenTheme
                        }

                        it("returns the right ImageName") {
                            let actual = subject.heroImage
                            let expected = MavenImage.ImageName3.logoSpecialLight
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("dark") {
                        beforeEach {
                            fakeMavenTheme.stubIsLight = false
                            subject = AboutViewModel()
                            subject.theme = fakeMavenTheme
                        }

                        it("returns the right ImageName") {
                            let actual = subject.heroImage
                            let expected = MavenImage.ImageName3.logoSpecialDark
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
            
            describe("learnMoreButtonTitle") {
                beforeEach {
                    subject = AboutViewModel()
                }
                
                it("returns the right text") {
                    let actual = subject.learnMoreButtonTitle
                    let expected = "Learn more"
                    
                    expect(actual) == expected
                }
            }
            
            describe("privacyPolicyButtonTitle") {
                beforeEach {
                    subject = AboutViewModel()
                }
                
                it("returns the right text") {
                    let actual = subject.privacyPolicyButtonTitle
                    let expected = "Privacy Policy"
                    
                    expect(actual) == expected
                }
            }
            
            describe("learnMoreUrl") {
                beforeEach {
                    subject = AboutViewModel()
                }
                
                it("returns the right URL") {
                    let actual = subject.learnMoreUrl
                    let expected = URL(string: MavenConstants.listMavenURL)
                    
                    expect(actual) == expected
                }
            }
            
            describe("privacyPolicyUrl") {
                beforeEach {
                    subject = AboutViewModel()
                }
                
                it("returns the right URL") {
                    let actual = subject.privacyPolicyUrl
                    let expected = URL(string: MavenConstants.listMavenURL + "/privacy-policy")
                    
                    expect(actual) == expected
                }
            }
        }
    }
}
