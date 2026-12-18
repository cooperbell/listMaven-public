import Quick
import Nimble

@testable import listMaven

class UIViewExtensionSpec: QuickSpec {
    override func spec() {
        
        describe("applyShadowProperties") {
            describe("theme") {
                context("dark") {
                    var fakeView: UIView!
                    
                    beforeEach {
                        fakeView = UIView()
                        fakeView.applyShadowProperties(for: .modalCard, theme: .dark)
                    }
                    
                    it("sets the layer's shadowOpacity property to 0") {
                        let actual = fakeView.layer.shadowOpacity
                        let expected: Float = 0
                        
                        expect(actual) == expected
                    }
                }
                
                context("light") {
                    describe("ShadowViewContext") {
                        context("cardBackground") {
                            var fakeView: UIView!
                            
                            beforeEach {
                                fakeView = UIView()
                                fakeView.applyShadowProperties(for: .cardBackground, theme: .light)
                            }
                            
                            it("sets the right shadowColor") {
                                let actual = fakeView.layer.shadowColor
                                let expected = UIColor.darkGray.cgColor

                                expect(actual) == expected
                            }

                            it("sets the right shadowOffset") {
                                let actual = fakeView.layer.shadowOffset
                                let expected = CGSize(width: 0, height: 0)

                                expect(actual) == expected
                            }

                            it("sets the right shadowRadius") {
                                let actual = fakeView.layer.shadowRadius
                                let expected: CGFloat = 5

                                expect(actual) == expected
                            }

                            it("sets the right shadowOpacity") {
                                let actual = fakeView.layer.shadowOpacity
                                let expected: Float = 0.125

                                expect(actual) == expected
                            }
                        }
                        
                        context("modalCard") {
                            var fakeView: UIView!
                            
                            beforeEach {
                                fakeView = UIView()
                                fakeView.applyShadowProperties(for: .modalCard, theme: .light)
                            }
                            
                            it("sets the right shadowColor") {
                                let actual = fakeView.layer.shadowColor
                                let expected = UIColor.listActionsViewShadow.cgColor

                                expect(actual) == expected
                            }

                            it("sets the right shadowOffset") {
                                let actual = fakeView.layer.shadowOffset
                                let expected = CGSize(width: 0, height: 10)

                                expect(actual) == expected
                            }

                            it("sets the right shadowRadius") {
                                let actual = fakeView.layer.shadowRadius
                                let expected: CGFloat = 33

                                expect(actual) == expected
                            }

                            it("sets the right shadowOpacity") {
                                let actual = fakeView.layer.shadowOpacity
                                let expected: Float = 0.25

                                expect(actual) == expected
                            }
                        }
                        
                        context("tableViewCell") {
                            var fakeView: UIView!
                            
                            beforeEach {
                                fakeView = UIView()
                                fakeView.applyShadowProperties(for: .tableViewCell, theme: .light)
                            }
                            
                            it("sets the right shadowColor") {
                                let actual = fakeView.layer.shadowColor
                                let expected = UIColor.shadowGray2.cgColor

                                expect(actual) == expected
                            }

                            it("sets the right shadowOffset") {
                                let actual = fakeView.layer.shadowOffset
                                let expected = CGSize(width: 0, height: 6)

                                expect(actual) == expected
                            }

                            it("sets the right shadowRadius") {
                                let actual = fakeView.layer.shadowRadius
                                let expected: CGFloat = 6

                                expect(actual) == expected
                            }

                            it("sets the right shadowOpacity") {
                                let actual = fakeView.layer.shadowOpacity
                                let expected: Float = 1

                                expect(actual) == expected
                            }
                        }
                        
                        context("tableViewCellSecondary") {
                            var fakeView: UIView!
                            
                            beforeEach {
                                fakeView = UIView()
                                fakeView.applyShadowProperties(for: .tableViewCellSecondary, theme: .light)
                            }
                            
                            it("sets the right shadowColor") {
                                let actual = fakeView.layer.shadowColor
                                let expected = UIColor.shadowGray2.cgColor

                                expect(actual) == expected
                            }

                            it("sets the right shadowOffset") {
                                let actual = fakeView.layer.shadowOffset
                                let expected = CGSize(width: 0, height: 0)

                                expect(actual) == expected
                            }

                            it("sets the right shadowRadius") {
                                let actual = fakeView.layer.shadowRadius
                                let expected: CGFloat = 3

                                expect(actual) == expected
                            }

                            it("sets the right shadowOpacity") {
                                let actual = fakeView.layer.shadowOpacity
                                let expected: Float = 0.25

                                expect(actual) == expected
                            }
                        }
                        
                        context("actionButton") {
                            var fakeView: UIView!
                            
                            beforeEach {
                                fakeView = UIView()
                                fakeView.applyShadowProperties(for: .actionButton, theme: .light)
                            }
                            
                            it("sets the right shadowColor") {
                                let actual = fakeView.layer.shadowColor
                                let expected = UIColor.createShadowGray(val: 223).cgColor

                                expect(actual) == expected
                            }

                            it("sets the right shadowOffset") {
                                let actual = fakeView.layer.shadowOffset
                                let expected = CGSize(width: 0, height: 10)

                                expect(actual) == expected
                            }

                            it("sets the right shadowRadius") {
                                let actual = fakeView.layer.shadowRadius
                                let expected: CGFloat = 15

                                expect(actual) == expected
                            }

                            it("sets the right shadowOpacity") {
                                let actual = fakeView.layer.shadowOpacity
                                let expected: Float = 0.1

                                expect(actual) == expected
                            }
                        }
                        
                        context("custom") {
                            var fakeView: UIView!
                            var fakeShadowProps: ShadowProperties!
                            
                            beforeEach {
                                fakeView = UIView()
                                fakeShadowProps = ShadowProperties(
                                    color: .red,
                                    offset: CGSize(width: 11, height: 22),
                                    radius: 45,
                                    opacity: 0.67)
                                
                                
                                fakeView.applyShadowProperties(for: .custom(fakeShadowProps), theme: .light)
                            }
                            
                            it("sets the right shadowColor") {
                                let actual = fakeView.layer.shadowColor
                                let expected = fakeShadowProps.color.cgColor

                                expect(actual) == expected
                            }

                            it("sets the right shadowOffset") {
                                let actual = fakeView.layer.shadowOffset
                                let expected = fakeShadowProps.offset

                                expect(actual) == expected
                            }

                            it("sets the right shadowRadius") {
                                let actual = fakeView.layer.shadowRadius
                                let expected = fakeShadowProps.radius

                                expect(actual) == expected
                            }

                            it("sets the right shadowOpacity") {
                                let actual = fakeView.layer.shadowOpacity
                                let expected = fakeShadowProps.opacity

                                expect(actual) == expected
                            }
                        }
                    }
                }
            }
        }
        
        describe("applyCornerRadius()") {
            let fakeCornerRadius: CGFloat = 10
            var view: UIView!
            
            beforeEach {
                view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 50))
                view.applyCornerRadius(fakeCornerRadius)
            }
            
            it("applies the right corner radius") {
                let actual = view.layer.cornerRadius
                let expected: CGFloat = fakeCornerRadius
                
                expect(actual) == expected
            }
        }
        
        describe("applyActionButtonCornerRadius()") {
            var view: UIView!
            
            beforeEach {
                view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 50))
                view.applyActionButtonCornerRadius()
            }
            
            it("applies the right corner radius") {
                let actual = view.layer.cornerRadius
                let expected: CGFloat = 15
                
                expect(actual) == expected
            }
        }
    
        describe("applyMaxCornerRadius()") {
            var view: UIView!
            
            beforeEach {
                view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 50))
                view.applyMaxCornerRadius()
            }
            
            it("applies the right corner radius") {
                let actual = view.layer.cornerRadius
                let expected = view.frame.height / 2
                
                expect(actual) == expected
            }
        }
        
        describe("maskCorners(_:)") {
            describe("maskedCorners param") {
                var view: UIView!
                context("all") {
                    beforeEach {
                        view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 50))
                        view.maskCorners(.all)
                    }
                    
                    it("masks the right corners") {
                        let actual = view.layer.maskedCorners
                        let expected = MaskedCorners.all.rawValue
                        
                        expect(actual) == expected
                    }
                }
                
                context("bottom") {
                    beforeEach {
                        view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 50))
                        view.maskCorners(.bottom)
                    }
                    
                    it("masks the right corners") {
                        let actual = view.layer.maskedCorners
                        let expected = MaskedCorners.bottom.rawValue
                        
                        expect(actual) == expected
                    }
                }
                
                context("top") {
                    beforeEach {
                        view = UIView(frame: CGRect(x: 0, y: 0, width: 100, height: 50))
                        view.maskCorners(.top)
                    }
                    
                    it("masks the right corners") {
                        let actual = view.layer.maskedCorners
                        let expected = MaskedCorners.top.rawValue
                        
                        expect(actual) == expected
                    }
                }
            }
        }
        
        describe("hasSuperview") {
            var view: UIView!
            var superview: UIView!
            
            beforeEach {
                view = UIView()
                superview = UIView()
                superview.addSubview(view)
            }
            
            it("has the correct superview") {
                let actual = view.hasSuperview(superview)
                
                expect(actual).to(beTrue())
            }
        }
    }
}
