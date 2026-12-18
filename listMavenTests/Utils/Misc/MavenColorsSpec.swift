import Quick
import Nimble

@testable import listMaven

class MavenColorsSpec: QuickSpec {
    override func spec() {
        var subject: MavenColors!
        var fakeMavenTheme: FakeMavenTheme!
        
        beforeEach {
            subject = MavenColors()
            fakeMavenTheme = FakeMavenTheme()
            
            subject.mavenTheme = fakeMavenTheme
        }
        
        describe("Public methods") {
            describe("get(_ color:)") {
                describe("color case") {
                    context("labelPrimary") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.labelPrimary).cgColor
                                    let expected = UIColor.mavenOffBlack.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.labelPrimary).cgColor
                                    let expected = UIColor.mavenOffWhite.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("labelPrimaryReversed") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.labelPrimaryReversed).cgColor
                                    let expected = UIColor.white.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.labelPrimaryReversed).cgColor
                                    let expected = UIColor.mavenOffBlack.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("labelSecondary") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.labelSecondary).cgColor
                                    let expected = UIColor.mavenGrayLight.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.labelSecondary).cgColor
                                    let expected = UIColor.mavenGrayDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("backgroundPrimary") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.backgroundPrimary).cgColor
                                    let expected = UIColor.backgroundPrimaryLight.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.backgroundPrimary).cgColor
                                    let expected = UIColor.backgroundPrimaryDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("backgroundSecondary") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.backgroundSecondary).cgColor
                                    let expected = UIColor.white.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.backgroundSecondary).cgColor
                                    let expected = UIColor.backgroundSecondaryDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("cardBackgroundView") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.cardBackgroundView).cgColor
                                    let expected = UIColor.cardViewBackgroundLight.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.cardBackgroundView).cgColor
                                    let expected = UIColor.backgroundPrimaryDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("dimmerView") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.dimmerView).cgColor
                                    let expected = UIColor.dimmerView.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.dimmerView).cgColor
                                    let expected = UIColor.black.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("separator") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.separator).cgColor
                                    let expected = UIColor.separatorLight.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.separator).cgColor
                                    let expected = UIColor.separatorDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("highlightedPrimary") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.highlightedPrimary).cgColor
                                    let expected = UIColor.highlightedPrimaryLight.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.highlightedPrimary).cgColor
                                    let expected = UIColor.highlightedPrimaryDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("highlightedSecondary") {
                        describe("theme") {
                            context("light") {
                                beforeEach {
                                    fakeMavenTheme.theme = .light
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.highlightedSecondary).cgColor
                                    let expected = UIColor.mavenOffWhite.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dark") {
                                beforeEach {
                                    fakeMavenTheme.theme = .dark
                                }
                                
                                it("returns the right color") {
                                    let actual = subject.get(.highlightedSecondary).cgColor
                                    let expected = UIColor.highlightedSecondaryDark.cgColor
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                        
                        context("segmentedControlBackground") {
                            describe("theme") {
                                context("light") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .light
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.segmentedControlBackground).cgColor
                                        let expected = UIColor.segmentedControl.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                                
                                context("dark") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .dark
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.segmentedControlBackground).cgColor
                                        let expected = UIColor.backgroundSecondaryDark.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                            }
                        }
                        
                        context("segmentedControlForeground") {
                            describe("theme") {
                                context("light") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .light
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.segmentedControlForeground).cgColor
                                        let expected = UIColor.white.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                                
                                context("dark") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .dark
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.segmentedControlForeground).cgColor
                                        let expected = UIColor.backgroundPrimaryDark.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                            }
                        }
                        
                        context("disabled") {
                            describe("theme") {
                                context("light") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .light
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.disabled).cgColor
                                        let expected = UIColor.disabledGrayLight.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                                
                                context("dark") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .dark
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.disabled).cgColor
                                        let expected = UIColor.disabledGrayDark.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                            }
                        }
                        
                        context("listActionsSeparator") {
                            describe("theme") {
                                context("light") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .light
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.listActionsSeparator).cgColor
                                        let expected = UIColor.listActionsViewSeparatorLight.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                                
                                context("dark") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .dark
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.listActionsSeparator).cgColor
                                        let expected = UIColor.listActionsViewSeparatorDark.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                            }
                        }
                        
                        context("destructive") {
                            describe("theme") {
                                context("light") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .light
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.destructive).cgColor
                                        let expected = UIColor.mavenRed.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                                
                                context("dark") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .dark
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.destructive).cgColor
                                        let expected = UIColor.mavenRed.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                            }
                        }
                        
                        context("destructiveHighlighted") {
                            describe("theme") {
                                context("light") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .light
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.destructiveHighlighted).cgColor
                                        let expected = UIColor.mavenRedHighlighted.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                                
                                context("dark") {
                                    beforeEach {
                                        fakeMavenTheme.theme = .dark
                                    }
                                    
                                    it("returns the right color") {
                                        let actual = subject.get(.destructiveHighlighted).cgColor
                                        let expected = UIColor.mavenRedHighlighted.cgColor
                                        
                                        expect(actual) == expected
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
}
