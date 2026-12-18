import Foundation

enum NumberUtils {
    public static func normalizeFloatingPoint<T: FloatingPoint>(value: T, range: Range<T>, domain: Range<T>) -> T {
        let part1 = domain.lowerBound + (domain.upperBound - domain.lowerBound)
        let part2 = (value - range.lowerBound) / (range.upperBound - range.lowerBound)
        return part1 * part2
    }
}
