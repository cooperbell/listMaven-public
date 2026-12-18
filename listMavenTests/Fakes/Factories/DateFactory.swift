import Foundation

@testable import listMaven

class DateFactory {
    static var stubDistantPast: Date {
        Date.distantPast
    }

    static func stubCurrentDate() -> Date {
        return Date()
    }
    
    static func stubMinutesAgo(_ minutes: Int, from date: Date) -> Date? {
        Calendar.current.date(
            byAdding: .minute,
            value: -minutes,
            to: date)
    }

    static func stubDate(_ components: DateComponents) -> Date {
        return Calendar(identifier: .gregorian).date(from: components)!
    }
    
    static func stubDateArray(
        numElements: Int = Int.random(in: 2..<5)
    ) -> [Date] {
        var arr: [Date] = []
        for _ in 0..<numElements { arr.append(Date()) }
        return arr
    }
}
