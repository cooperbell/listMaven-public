//import Quick
//import Nimble
//
//@testable import listMaven
//
//class OnboardingViewModelSpec: QuickSpec {
//    override func spec() {
//        var subject: OnboardingViewModel!
//        var fakeMavenTheme: FakeMavenTheme!
//
//        beforeEach {
//            fakeMavenTheme = FakeMavenTheme()
//        }
//
//        describe("init") {
//            describe("data source") {
//                describe("theme") {
//                    context("light") {
//                        beforeEach {
//                            fakeMavenTheme.stubIsLight = true
//                            subject = OnboardingViewModel(theme: fakeMavenTheme)
//                        }
//
//                        it("creates the data source correctly") {
//                            let actual = subject.dataSource
//                            let expected = [
//                                OnboardingPageData(
//                                    imageName: .abstractedLogoLight,
//                                    bodyText: "Welcome! listMaven is a simple, fully-featured grocery list application. Swipe on to see how it works.",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .listsLight,
//                                    bodyText: "Organize your lists by store or however you'd like!",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .listLight,
//                                    bodyText: "Check off your items as you get them in the store.",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .sendViaListMavenLight,
//                                    bodyText: "Send your lists securely to other users.",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .manOnPhone,
//                                    bodyText: "Get started today!",
//                                    buttonTitle: "Get started")
//                            ]
//
//                            expect(actual) == expected
//                        }
//                    }
//
//                    context("dark") {
//                        beforeEach {
//                            fakeMavenTheme.stubIsLight = false
//                            subject = OnboardingViewModel(theme: fakeMavenTheme)
//                        }
//
//                        it("creates the data source correctly") {
//                            let actual = subject.dataSource
//                            let expected = [
//                                OnboardingPageData(
//                                    imageName: .abstractedLogoDark,
//                                    bodyText: "Welcome! listMaven is a simple, fully-featured grocery list application. Swipe on to see how it works.",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .listsDark,
//                                    bodyText: "Organize your lists by store or however you'd like!",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .listDark,
//                                    bodyText: "Check off your items as you get them in the store.",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .sendViaListMavenDark,
//                                    bodyText: "Send your lists securely to other users.",
//                                    buttonTitle: nil),
//                                OnboardingPageData(
//                                    imageName: .manOnPhone,
//                                    bodyText: "Get started today!",
//                                    buttonTitle: "Get started")
//                            ]
//
//                            expect(actual) == expected
//                        }
//                    }
//                }
//            }
//        }
//
//        describe("public methods") {
//            describe("getOnboardingPageDataForIndex(_:)") {
//                var fakeOnboardingPageData: OnboardingPageData!
//
//                beforeEach {
//                    fakeOnboardingPageData = OnboardingPageData(
//                        imageName: .testImage,
//                        bodyText: "fakeBodyText",
//                        buttonTitle: "fakeButtonTitle")
//                    subject = OnboardingViewModel()
//                    subject.dataSource = [fakeOnboardingPageData]
//                }
//
//                it("returns the right data source element") {
//                    let actual = subject.getOnboardingPageDataForIndex(0)
//                    let expected = fakeOnboardingPageData
//
//                    expect(actual) == expected
//                }
//            }
//
//            describe("getOnboardingSubmitInfoViewModel()") {
//                beforeEach {
//                    subject = OnboardingViewModel()
//                }
//
//                it("returns a view model of the right type") {
//                    let actual = subject.getOnboardingSubmitInfoViewModel()
//                    let expected = OnboardingSubmitInfoViewModel.self
//
//                    expect(actual).to(beAKindOf(expected))
//                }
//            }
//        }
//    }
//}
