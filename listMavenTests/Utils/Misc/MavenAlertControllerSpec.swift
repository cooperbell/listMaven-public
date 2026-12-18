import Quick
import Nimble

@testable import listMaven

class MavenAlertControllerSpec: QuickSpec {
    override func spec() {
        var subject: MavenAlertController!
        var fakeControllerPresenter: FakeControllerPresenter!
        
        beforeEach {
            subject = MavenAlertController()
            fakeControllerPresenter = FakeControllerPresenter()
            
            subject.controllerPresenter = fakeControllerPresenter
        }
    
        describe("Public Methods") {
            describe("showOkayAlert()") {
                let fakeViewController = UIViewController()
                let fakeTitle = "fakeTitle"
                let fakeMessage = "fakeMessage"
                var capturedAlert: UIAlertController?
                
                beforeEach {
                    subject.showOkayAlert(
                        from: fakeViewController,
                        title: fakeTitle,
                        message: fakeMessage) { }
                    
                    capturedAlert = fakeControllerPresenter.capturedPresentedController as? UIAlertController
                }
                
                it("presents an alert") {
                    let actual = capturedAlert
                    
                    expect(actual).toNot(beNil())
                }
                
                it("gives the alert the right title") {
                    let actual = capturedAlert?.title
                    let expected = fakeTitle
                    
                    expect(actual) == expected
                }
                
                it("gives the alert the right message") {
                    let actual = capturedAlert?.message
                    let expected = fakeMessage
                    
                    expect(actual) == expected
                }
            }
            
            describe("showConfirmCancelAlert()") {
                let fakeViewController = UIViewController()
                let fakeTitle = "fakeTitle"
                let fakeMessage = "fakeMessage"
                var capturedAlert: UIAlertController?
                var capturedCompletionValue: Bool?
                
                beforeEach {
                    subject.showConfirmCancelAlert(
                        from: fakeViewController,
                        title: fakeTitle,
                        message: fakeMessage) { capturedCompletionValue = $0 }
                    
                    capturedAlert = fakeControllerPresenter.capturedPresentedController as? UIAlertController
                }
                
                it("presents an alert") {
                    let actual = capturedAlert
                    
                    expect(actual).toNot(beNil())
                }
                
                it("gives the alert the right title") {
                    let actual = capturedAlert?.title
                    let expected = fakeTitle
                    
                    expect(actual) == expected
                }
                
                it("gives the alert the right message") {
                    let actual = capturedAlert?.message
                    let expected = fakeMessage
                    
                    expect(actual) == expected
                }
                
                context("user taps Yes") {
                    beforeEach {
                        capturedAlert?.tapButton(title: "Yes")
                    }
                    
                    it("propagates back the right value") {
                        let actual = capturedCompletionValue
                        
                        expect(actual).to(beTrue())
                    }
                }
                
                context("user taps cancel") {
                    beforeEach {
                        capturedAlert?.tapButton(title: "Cancel")
                    }

                    it("does not propagate back a value") {
                        let actual = capturedCompletionValue

                        expect(actual).to(beFalse())
                    }
                }
            }

            describe("showTextfieldAlert()") {
                let fakeViewController = UIViewController()
                let fakeTitle = "fakeTitle"
                let fakeMessage = "fakeMessage"
                let fakeDefaultText = "fakeDefaultText"
                var capturedAlert: UIAlertController?
                var capturedCompletionValue: String?
                
                beforeEach {
                    subject.showTextfieldAlert(
                        from: fakeViewController,
                        title: fakeTitle,
                        message: fakeMessage,
                        defaultText: fakeDefaultText) { capturedCompletionValue = $0 }
                    
                    capturedAlert = fakeControllerPresenter.capturedPresentedController as? UIAlertController
                }
                
                it("presents an alert") {
                    let actual = capturedAlert
                    
                    expect(actual).toNot(beNil())
                }
                
                it("gives the alert the right title") {
                    let actual = capturedAlert?.title
                    let expected = fakeTitle
                    
                    expect(actual) == expected
                }
                
                it("gives the alert the right message") {
                    let actual = capturedAlert?.message
                    let expected = fakeMessage
                    
                    expect(actual) == expected
                }
                
                describe("textfield properties") {
                    it("sets the right returnKeyType") {
                        let actual = capturedAlert?.textFields?[0].returnKeyType
                        let expected = UIReturnKeyType.done
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right boolean for enablesReturnKeyAutomatically") {
                        let actual = capturedAlert?.textFields?[0].enablesReturnKeyAutomatically
                        
                        expect(actual).to(beTrue())
                    }
                    
                    it("sets the right autocapitalizationType") {
                        let actual = capturedAlert?.textFields?[0].autocapitalizationType
                        let expected = UITextAutocapitalizationType.words
                        
                        expect(actual) == expected
                    }
                    
                    it("sets the right text") {
                        let actual = capturedAlert?.textFields?[0].text
                        let expected = fakeDefaultText
                        
                        expect(actual) == expected
                    }
                }
                
                context("user taps done") {
                    beforeEach {
                        capturedCompletionValue = nil
                        capturedAlert?.tapButton(title: "Done")
                    }
                    
                    it("propagates back the right value") {
                        let actual = capturedCompletionValue
                        let expected = fakeDefaultText
                        
                        expect(actual) == expected
                    }
                }
                
                context("user taps cancel") {
                    beforeEach {
                        capturedCompletionValue = nil
                        capturedAlert?.tapButton(title: "Cancel")
                    }

                    it("does not propagate back a value") {
                        let actual = capturedCompletionValue

                        expect(actual).to(beNil())
                    }
                }
            }
        }
    }
}
