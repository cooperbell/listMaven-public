//import Quick
//import Nimble
//
//@testable import listMaven
//
//class CategoryCollectionViewCellViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: CategoryCollectionViewCellViewModel!
//        var fakeMavenImage: FakeMavenImage!
//        
//        beforeEach {
//            fakeMavenImage = FakeMavenImage()
//        }
//        
//        describe("init") {
//            let fakeSelected = true
//            
//            beforeEach {
//                subject = CategoryCollectionViewCellViewModel(imageName: .testImage, selected: fakeSelected)
//            }
//            
//            it("sets the showBackgroundView property correctly") {
//                let actual = subject.showBackgroundView
//                let expected = fakeSelected
//                
//                expect(actual) == expected
//            }
//        }
//        
//        describe("properties") {
//            describe("image") {
//                let fakeImageName = ImageName.testImage
//                var returnedImage: UIImage?
//
//                beforeEach {
//                    fakeMavenImage.fromFileStubReturn = ImageFactory.fakeImage
//                    subject = CategoryCollectionViewCellViewModel(imageName: fakeImageName, selected: true)
//                    subject.mavenImage = fakeMavenImage
//
//                    returnedImage = subject.image
//                }
//                
//                it("calls MavenImage's fromFile method with the right ImageName") {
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
