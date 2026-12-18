import Foundation

@testable import listMaven

class FakeMavenCalendar: MavenCalendarProtocol {
    
    var getComponentCapturedComponentParam: Calendar.Component?
    var getComponentCapturedFromDateParam: Date?
    var getComponentStubReturnValue: Int?
    
    func getComponent(
        _ component: Calendar.Component,
        from date: Date
    ) -> Int {
        getComponentCapturedComponentParam = component
        getComponentCapturedFromDateParam = date
        return getComponentStubReturnValue ?? 0
    }
}
