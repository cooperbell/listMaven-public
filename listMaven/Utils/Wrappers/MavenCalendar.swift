import Foundation

protocol MavenCalendarProtocol {
    func getComponent(
        _ component: Calendar.Component,
        from date: Date
    ) -> Int
}

class MavenCalendar: MavenCalendarProtocol {
    // MARK: - Private properties

    private let calendar = Calendar.current

    // MARK: - Public methods

    func getComponent(
        _ component: Calendar.Component,
        from date: Date
    ) -> Int {
        return calendar.component(component, from: date)
    }
}
