import Foundation

extension Array where Element == ItemProperty {
    var activeSortedFirst: [ItemProperty] {
        sorted {
            let active0 = $0.getActive()
            let active1 = $1.getActive()

            return active0 && !active1
        }
    }
}
