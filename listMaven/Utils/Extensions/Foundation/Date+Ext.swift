import Foundation

extension Date {
    // MARK: - Public properties

    var formatToMediumDateStyle: String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .medium
        dateFormatter.timeStyle = .none
        return dateFormatter.string(from: self)
    }

    // MARK: - Static methods

    static func monthsAgo(_ months: Int, from date: Date) -> Date? {
        Calendar.current.date(
            byAdding: .month,
            value: -months,
            to: date)
    }

    // MARK: - Public methods

    func format(
        _ dateFormat: CommonDateFormat
    ) -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.locale = Locale(identifier: "en_US_POSIX")
        dateFormatter.dateFormat = dateFormat.rawValue
        return dateFormatter.string(from: self)
    }

    func isLongerThan(minutes threshold: Double) -> Bool {
        let elapsedMilli = Date().timeIntervalSince(self)
        let elapsedMinutes = (elapsedMilli / 60)
        return elapsedMinutes > threshold
    }

    func isLongerThan(weeks: Int) -> Bool {
        let minutes = Double(weeks * 10080)
        return isLongerThan(minutes: minutes)
    }

    func soonerThan(_ date: Date) -> Bool {
        self > date
    }

    // MARK: - Enum

    enum CommonDateFormat: String {
        case iso = "yyyy-MM-dd"
        case isoFull = "yyyy-MM-dd'T'HH:mm:ssZZZZZ"
    }
}
