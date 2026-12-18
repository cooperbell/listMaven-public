import Quick
import Nimble

@testable import listMaven

class CommonCategorySpec: QuickSpec {
    override func spec() {
        describe("Properties") {
            describe("MavenImageName") {
                describe("common category case") {
                    context("alcohol") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.alcohol.mavenImageName
                            let expected = ImageName.categoryAlcohol
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("bakery") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.bakery.mavenImageName
                            let expected = ImageName.categoryBakery
                            
                            expect(actual) == expected
                        }
                    }

                    context("dairy") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.dairy.mavenImageName
                            let expected = ImageName.categoryDairy
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("deli") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.deli.mavenImageName
                            let expected = ImageName.categoryDeli
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("frozen") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.frozen.mavenImageName
                            let expected = ImageName.categoryFrozen
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("fruits") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.fruits.mavenImageName
                            let expected = ImageName.categoryFruits
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("general") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.general.mavenImageName
                            let expected = ImageName.categoryOther
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("health") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.health.mavenImageName
                            let expected = ImageName.categoryHealthBeauty
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("meat") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.meat.mavenImageName
                            let expected = ImageName.categoryMeat
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("pets") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.pets.mavenImageName
                            let expected = ImageName.categoryPets
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("produce") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.produce.mavenImageName
                            let expected = ImageName.categoryProduce
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("snacks") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.snacks.mavenImageName
                            let expected = ImageName.categorySnacks
                            
                            expect(actual) == expected
                        }
                    }
                    
                    context("vegetables") {
                        it("returns the right MavenImage ImageName case") {
                            let actual = CommonCategory.vegetables.mavenImageName
                            let expected = ImageName.categoryVegetables
                            
                            expect(actual) == expected
                        }
                    }
                }
            }
        }
        
        describe("Public static methods") {
            describe("getFrom(_:)") {
                context("category name is nil") {
                    it("correctly returns general") {
                        let actual = CommonCategory.getFrom(nil)
                        let expected = CommonCategory.general
                        
                        expect(actual) == expected
                    }
                }
                
                describe("edge cases") {
                    context("common category root word part of a larger string") {
                        context("category") {
                            it("correctly returns general") {
                                let actual = CommonCategory.getFrom("category")
                                let expected = CommonCategory.general
                                
                                expect(actual) == expected
                            }
                        }
                        
                        context("cat food") {
                            it("correctly returns general") {
                                let actual = CommonCategory.getFrom("cat food")
                                let expected = CommonCategory.pets
                                
                                expect(actual) == expected
                            }
                        }
                    }
                }
                
                describe("common categories") {
                    context("produce") {
                        describe("root words") {
                            context("produce") {
                                it("correctly returns produce") {
                                    let actual = CommonCategory.getFrom("Produce")
                                    let expected = CommonCategory.produce
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("dairy") {
                        describe("root words") {
                            context("dairy") {
                                it("correctly returns dairy") {
                                    let actual = CommonCategory.getFrom("Dairy")
                                    let expected = CommonCategory.dairy
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("egg") {
                                it("correctly returns dairy") {
                                    let actual = CommonCategory.getFrom("Eggs")
                                    let expected = CommonCategory.dairy
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("milk") {
                                it("correctly returns dairy") {
                                    let actual = CommonCategory.getFrom("Milk")
                                    let expected = CommonCategory.dairy
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("meat") {
                        describe("root words") {
                            context("meat") {
                                it("correctly returns meat") {
                                    let actual = CommonCategory.getFrom("Meat")
                                    let expected = CommonCategory.meat
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("vegetables") {
                        describe("root words") {
                            context("vegetable") {
                                it("correctly returns meat") {
                                    let actual = CommonCategory.getFrom("Vegetables")
                                    let expected = CommonCategory.vegetables
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("snacks") {
                        describe("root words") {
                            context("snack") {
                                it("correctly returns snacks") {
                                    let actual = CommonCategory.getFrom("Snacks")
                                    let expected = CommonCategory.snacks
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("pantry") {
                                it("correctly returns snacks") {
                                    let actual = CommonCategory.getFrom("Pantry")
                                    let expected = CommonCategory.snacks
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("alcohol") {
                        describe("root words") {
                            context("alcohol") {
                                it("correctly returns alcohol") {
                                    let actual = CommonCategory.getFrom("Alcohol")
                                    let expected = CommonCategory.alcohol
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("fruits") {
                        describe("root words") {
                            context("fruit") {
                                it("correctly returns fruits") {
                                    let actual = CommonCategory.getFrom("Fruits")
                                    let expected = CommonCategory.fruits
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("pets") {
                        describe("root words") {
                            context("pet") {
                                it("correctly returns pets") {
                                    let actual = CommonCategory.getFrom("Pets")
                                    let expected = CommonCategory.pets
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("dog") {
                                it("correctly returns pets") {
                                    let actual = CommonCategory.getFrom("Dog Food")
                                    let expected = CommonCategory.pets
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("cat") {
                                it("correctly returns pets") {
                                    let actual = CommonCategory.getFrom("Cat Food")
                                    let expected = CommonCategory.pets
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("animal") {
                                it("correctly returns pets") {
                                    let actual = CommonCategory.getFrom("Animal")
                                    let expected = CommonCategory.pets
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("health") {
                        describe("root words") {
                            context("health") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Health")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("beauty") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Beauty")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("pharmacy") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Pharmacy")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("household") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Household items")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("hygiene") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Hygiene Products")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("toiletries") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Toiletries")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("cleaning") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Cleaning Supplies")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("medicine") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Medicine Aisle")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("bathroom") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Bathroom")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("personal care") {
                                it("correctly returns health") {
                                    let actual = CommonCategory.getFrom("Personal Care")
                                    let expected = CommonCategory.health
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("bakery") {
                        describe("root words") {
                            context("bakery") {
                                it("correctly returns bakery") {
                                    let actual = CommonCategory.getFrom("Bakery")
                                    let expected = CommonCategory.bakery
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("bread") {
                                it("correctly returns bakery") {
                                    let actual = CommonCategory.getFrom("Bread")
                                    let expected = CommonCategory.bakery
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("beverages") {
                        describe("root words") {
                            context("Beverage") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Beverage")
                                    let expected = CommonCategory.beverages
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("Drinks") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Drinks")
                                    let expected = CommonCategory.beverages
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("Pop") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Pop")
                                    let expected = CommonCategory.beverages
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("Soda") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Soda")
                                    let expected = CommonCategory.beverages
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("Juice") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Juice")
                                    let expected = CommonCategory.beverages
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("condiments") {
                        describe("root words") {
                            context("condiments") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("condiments")
                                    let expected = CommonCategory.condiments

                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("deli") {
                        describe("root words") {
                            context("deli") {
                                it("correctly returns snacks") {
                                    let actual = CommonCategory.getFrom("Deli")
                                    let expected = CommonCategory.deli
                                    
                                    expect(actual) == expected
                                }
                            }
                            
                            context("delicatessen") {
                                it("correctly returns snacks") {
                                    let actual = CommonCategory.getFrom("Delicatessen")
                                    let expected = CommonCategory.deli
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("fish") {
                        describe("root words") {
                            context("fish") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("fish")
                                    let expected = CommonCategory.fish

                                    expect(actual) == expected
                                }
                            }
                            
                            context("seafood") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("seafood")
                                    let expected = CommonCategory.fish

                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("spices and baking") {
                        describe("root words") {
                            context("fish") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Spices")
                                    let expected = CommonCategory.spicesBaking

                                    expect(actual) == expected
                                }
                            }
                            
                            context("seafood") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Seasonings")
                                    let expected = CommonCategory.spicesBaking

                                    expect(actual) == expected
                                }
                            }
                            
                            context("seafood") {
                                it("returns the right CommonCategory") {
                                    let actual = CommonCategory.getFrom("Baking")
                                    let expected = CommonCategory.spicesBaking

                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                    
                    context("frozen") {
                        describe("root words") {
                            context("frozen") {
                                it("correctly returns snacks") {
                                    let actual = CommonCategory.getFrom("Frozen")
                                    let expected = CommonCategory.frozen
                                    
                                    expect(actual) == expected
                                }
                            }
                        }
                    }
                }
                
                context("category name has root words fruit and vegetable") {
                    it("correctly returns produce") {
                        let actual = CommonCategory.getFrom("Fruits and Vegetables")
                        let expected = CommonCategory.produce
                        
                        expect(actual) == expected
                    }
                }
            }
        }
    }
}
