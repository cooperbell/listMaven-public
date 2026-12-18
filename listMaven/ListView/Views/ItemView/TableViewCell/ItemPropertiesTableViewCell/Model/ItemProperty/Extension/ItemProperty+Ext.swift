import Foundation

extension ItemProperty {
    func getActive() -> Bool {
        switch self {
        case let .category(data):
            return data.active
        case let .quantity(data):
            return data.active
        }
    }
}
