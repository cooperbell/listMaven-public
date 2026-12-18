import Foundation

extension Array {
    // MARK: - Public Properties

    /// A Boolean value indicating whether the collection is not empty.
    var isNotEmpty: Bool {
        !isEmpty
    }

    /// The position of the last valid subscript argument
    var lastIndex: Int {
        endIndex - 1
    }

    // MARK: - Public Methods

    /// Returns an array containing the non-`nil`, in order,
    /// elements of the sequence that satisfy the given predicate.
    func compactFilter(_ isIncluded: (Element) -> Bool?) -> [Element] {
        filter { isIncluded($0) ?? false }
    }

    // MARK: - Mutating Methods

    /// Adds the elements of a sequence to the end of the array.
    mutating func append<S>(_ newElements: S) where Element == S.Element, S: Sequence {
        append(contentsOf: newElements)
    }

    /// Adds a new element at the beginning of the array.
    mutating func prepend(_ newElement: Element) {
        guard !isEmpty else {
            self = [newElement]
            return
        }

        insert(newElement, at: 0)
    }

    /// Moves an existing element from a source to destination index
    mutating func move(from sourceIndex: Int, to destIndex: Int) {
        guard indices.contains(sourceIndex) else {
            return
        }

        let element = remove(at: sourceIndex)
        insert(element, at: destIndex)
    }
}

extension Array where Element: Hashable {
    // MARK: - Public Properties

    var asSet: Set<Element> {
        Set(self)
    }

    // MARK: - Public Methods

    func toSetFromPredicate<ElementOfResult: Hashable>(
        _ transform: (Element) -> ElementOfResult
    ) -> Set<Element> {
        Set(map { transform($0) })
            .compactMap { elmt in first { transform($0) == elmt } }
            .asSet
    }

    mutating func moveElement(_ element: Element, to newIndex: Int) {
        guard
            newIndex < endIndex,
            let index = self.firstIndex(of: element)
        else {
            return
        }

        let removedCategory = self.remove(at: index)
        self.insert(removedCategory, at: newIndex)
    }
}
