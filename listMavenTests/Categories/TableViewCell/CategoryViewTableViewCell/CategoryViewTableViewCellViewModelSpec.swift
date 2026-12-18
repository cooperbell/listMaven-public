//import Quick
//import Nimble
//
//@testable import listMaven
//class CategoryViewTableViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoryViewTableViewCellViewModel!
//        var fakeMavenImage: FakeMavenImage!
//        
//        beforeEach {
//            fakeMavenImage = FakeMavenImage()
//        }
//        
//        describe("init") {
//            let fakeCategoryName = "fakeCategoryName"
//            let fakeImageName = ImageName.testImage
//            beforeEach {
//                subject = CategoryViewTableViewCellViewModel(
//                    categoryName: fakeCategoryName,
//                    imageName: fakeImageName
//                )
//            }
//            
//            it("sets the categoryNameText var correctly") {
//                let actual = subject.categoryNameText
//                let expected = fakeCategoryName
//
//                expect(actual) == expected
//            }
//        }
//        
//        describe("Properties") {
//            describe("image") {
//                let fakeImageName = ImageName.testImage
//                var returnedImage: UIImage?
//                
//                beforeEach {
//                    fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                    subject = CategoryViewTableViewCellViewModel(
//                        categoryName: "fakeCategoryName",
//                        imageName: fakeImageName
//                    )
//                    
//                    subject.mavenImage = fakeMavenImage
//
//                    returnedImage = subject.image
//                }
//                
//                it("calls MavenImage's fromFile method with the right case") {
//                    let actual = fakeMavenImage.fromFileCapturedImageNamedParam[0]
//                    let expected = fakeImageName
//                    
//                    expect(actual) == expected
//                }
//                
//                it("returns the right image") {
//                    let actual = returnedImage?.pngData()
//                    let expected = fakeMavenImage.fromFileStubReturn?.pngData()
//                    
//                    expect(actual) == expected
//                }
//            }
//        }
//    }
//}
