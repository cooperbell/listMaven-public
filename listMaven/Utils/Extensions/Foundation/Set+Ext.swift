import Foundation

extension Set {
    var asArray: [Element] {
        Array(self)
    }

    func getComplementOf(
        _ set: Set<Element>
    ) -> Set<Element> {
        subtracting(set)
    }

    func getComplementOf<ElementOfResult: Hashable>(
        _ set: Set<Element>,
        comparator transform: (Element) -> ElementOfResult
    ) -> Set<Element> {
        let transformedSelf = map { transform($0) }.asSet
        let otherSetTransformed = set.map { transform($0) }.asSet
        let complementedByTransform = transformedSelf.subtracting(otherSetTransformed)
        return filter { complementedByTransform.contains(transform($0)) }
    }

    func intersection<ElementOfResult: Hashable>(
        _ set: Set<Element>,
        comparator transform: (Element) -> ElementOfResult
    ) -> Set<Element> {
        let transformedSelf = map { transform($0) }.asSet
        let otherSetTransformed = set.map { transform($0) }.asSet
        let intersectionByTransform = transformedSelf.intersection(otherSetTransformed)
        return filter { intersectionByTransform.contains(transform($0)) }
    }

    mutating func insert<ElementOfResult: Hashable>(
        _ obj: Element,
        comparator transform: (Element) -> ElementOfResult
    ) {
        if !map({ transform($0) }).contains(transform(obj)) {
            insert(obj)
        }
    }
}
