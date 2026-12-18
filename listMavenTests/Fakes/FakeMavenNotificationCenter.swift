import Foundation

@testable import listMaven

class FakeMavenNotificationCenter: MavenNotificationCenterProtocol {
    var addObserverCapturedObserverParam: Any?
    var addObserverCapturedSelectorParam: Selector?
    var addObserverCapturedNameParam: [MavenNotificationName] = []
    var addObserverCapturedObjectParam: [Any?] = []
    
    func addObserver(
        _ observer: Any,
        selector: Selector,
        name: MavenNotificationName,
        object: Any?
    ) {
        addObserverCapturedObserverParam = observer
        addObserverCapturedSelectorParam = selector
        addObserverCapturedNameParam.append(name)
        addObserverCapturedObjectParam.append(object)
    }

    func addObserver(
        _ observer: Any,
        selector: Selector,
        name: MavenNSNotificationName,
        object: Any?
    ) { }

    func removeObserver(
        _ observer: Any,
        name: MavenNSNotificationName,
        object: Any?
    ) { }
    
    var postCapturedNameParam: MavenNotificationName?
    var postCapturedObjectParam: Any?
    
    func post(
        name: MavenNotificationName,
        object: Any?
    ) {
        postCapturedNameParam = name
        postCapturedObjectParam = object
    }
}
