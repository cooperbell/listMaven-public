import Foundation

@testable import listMaven

class AddedItemDataRLMFactory {
    static func stubAddedItemDataRLM(
        addedItemData: AddedItemData = AddedItemDataFactory.stubAddedItemData(),
        partition: String = "partition"
    ) -> AddedItemDataRLM {
        AddedItemDataRLM(addedItemData, partition: partition)!
    }
    
    static func stubAddedItemDataRLMArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [AddedItemDataRLM] {
        var arr: [AddedItemDataRLM] = []
        for _ in 0..<numElements { arr.append(stubAddedItemDataRLM()) }
        return arr
    }
}

