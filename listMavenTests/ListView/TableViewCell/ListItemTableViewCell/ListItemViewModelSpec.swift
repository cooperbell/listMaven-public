//import Quick
//import Nimble
//
//@testable import listMaven
//
//class ListItemViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: ListItemViewModel!
//        var fakeMavenColors: FakeMavenColors!
//        
//        beforeEach {
//            fakeMavenColors = FakeMavenColors()
//        }
//        
//        describe("Init") {
//            let fakeListItem = ListItemFactory.stubListItem()
//            let fakeListViewRow = ListViewRowFactory.stubListViewRow(
//                rowType: ListViewRowType.item(fakeListItem),
//                maskedCorners: .all,
//                showSeparator: false)
//            beforeEach {
//                subject = ListItemViewModel(
//                    listItem: fakeListItem,
//                    maskedCorners: .all,
//                    showSeparator: false)
//            }
//            
//            it("sets the maskedCorners property correctly") {
//                let actual = subject.maskedCorners
//                let expected = fakeListViewRow.maskedCorners
//                
//                expect(actual) == expected
//            }
//            
//            it("sets the showSeparator property correctly") {
//                let actual = subject.hideSeparator
//                let expected = !fakeListViewRow.showSeparator
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Public Properties") {
//            describe("listItemNameText") {
//                context("listItem is not checked") {
//                    let fakeListItem = ListItemFactory.stubListItem()
//                    let fakeListViewRow = ListViewRowFactory.stubListViewRow(
//                        rowType: ListViewRowType.item(fakeListItem))
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: true)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.listItemNameText.string
//                        let expected = fakeListItem.name
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("does not apply a strikethough attribute") {
//                        let attributes = subject.listItemNameText.attributes(at: 0, effectiveRange: nil)
//                        
//                        let actual = attributes.contains { $0.key == .strikethroughStyle }
//                        
//                        expect(actual).to(beFalse())
//                    }
//                }
//                
//                context("listItem is checked") {
//                    let fakeListItem = ListItemFactory.stubListItem(checked: true)
//                    let fakeListViewRow = ListViewRowFactory.stubListViewRow(
//                        rowType: ListViewRowType.item(fakeListItem))
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.listItemNameText.string
//                        let expected = fakeListItem.name
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("applies a strikethough attribute") {
//                        let attributes = subject.listItemNameText.attributes(at: 0, effectiveRange: nil)
//                        
//                        let actual = attributes.contains { $0.key == .strikethroughStyle }
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//            }
//            
//            describe("listItemNameTextColor") {
//                context("listItem is not checked") {
//                    let fakeListItem = ListItemFactory.stubListItem(checked: false)
//                    var returnedColor: UIColor!
//                    
//                    beforeEach {
//                        fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                        subject.colors = fakeMavenColors
//                        
//                        returnedColor = subject.listItemNameTextColor
//                    }
//                    
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.labelPrimary
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("returns the right text color") {
//                        let actual = returnedColor?.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("listItem is checked") {
//                    let fakeListItem = ListItemFactory.stubListItem(checked: true)
//                    var returnedColor: UIColor!
//                    beforeEach {
//                        fakeMavenColors.getStubReturn = ColorFactory.fakeColor
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                        subject.colors = fakeMavenColors
//                        
//                        returnedColor = subject.listItemNameTextColor
//                    }
//                    
//                    it("calls the MavenColors' get method with the right case") {
//                        let actual = fakeMavenColors.getCapturedColorParam[0]
//                        let expected = MavenColor.labelSecondary
//                        
//                        expect(actual) == expected
//                    }
//                    
//                    it("returns the right text color") {
//                        let actual = returnedColor?.cgColor
//                        let expected = fakeMavenColors.getStubReturn?.cgColor
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//            
//            describe("subtitleTextExists") {
//                context("listItem.quantity is non nil") {
//                    let fakeListItem = ListItemFactory.stubListItem(quantity: 5)
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right bool") {
//                        let actual = subject.subtitleTextExists
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//                
//                context("listItem.notes is non nil") {
//                    let fakeListItem = ListItemFactory.stubListItem(notes: "notes")
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right bool") {
//                        let actual = subject.subtitleTextExists
//                        
//                        expect(actual).to(beTrue())
//                    }
//                }
//                
//                context("both listItem.quantity, listItem.notes are nil") {
//                    let fakeListItem = ListItemFactory.stubListItem(notes: nil, quantity: nil)
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right bool") {
//                        let actual = subject.subtitleTextExists
//                        
//                        expect(actual).to(beFalse())
//                    }
//                }
//            }
//            
//            describe("subtitleText") {
//                context("just quantity") {
//                    let fakeListItem = ListItemFactory.stubListItem(notes: nil, quantity: 5)
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.subtitleText
//                        let expected = "\(fakeListItem.quantity!)"
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("just notes") {
//                    let fakeListItem = ListItemFactory.stubListItem(notes: "fakeNotes", quantity: nil)
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.subtitleText
//                        let expected = fakeListItem.notes
//                        
//                        expect(actual) == expected
//                    }
//                }
//                
//                context("both quantity and notes") {
//                    let fakeListItem = ListItemFactory.stubListItem(notes: "fakeNotes", quantity: 5)
//                    beforeEach {
//                        subject = ListItemViewModel(
//                            listItem: fakeListItem,
//                            maskedCorners: .all,
//                            showSeparator: false)
//                    }
//                    
//                    it("returns the right text") {
//                        let actual = subject.subtitleText
//                        let expected = "(\(fakeListItem.quantity!)) \(fakeListItem.notes!)"
//                        
//                        expect(actual) == expected
//                    }
//                }
//            }
//        }
//    }
//}
