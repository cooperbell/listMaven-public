//import Quick
//import Nimble
//
//@testable import listMaven
//
//class RadioButtonOptionTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: RadioButtonOptionTableViewCellViewModel!
//        
//        describe("public properties") {
//            describe("optionTitle") {
//                let fakeRadioOption = RadioOptionFactory.stub()
//                beforeEach {
//                    subject = RadioButtonOptionTableViewCellViewModel(radioOption: fakeRadioOption)
//                }
//                
//                it("returns the right string") {
//                    let actual = subject.optionTitle
//                    let expected = fakeRadioOption.title
//                    
//                    expect(actual) == expected
//                }
//            }
//            
//            describe("fillRadioButton") {
//                let fakeRadioOption = RadioOptionFactory.stub()
//                beforeEach {
//                    subject = RadioButtonOptionTableViewCellViewModel(radioOption: fakeRadioOption)
//                }
//                
//                it("returns the right value") {
//                    let actual = subject.fillRadioButton
//                    let expected = fakeRadioOption.selected
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
