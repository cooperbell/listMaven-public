import Foundation

extension QuantityTypeRLM {
    // MARK: - Methods

    func overwriteFrom(_ quantityType: QuantityType) {
        if let name = quantityType.name {
            self.name = name
        }
    }
}
