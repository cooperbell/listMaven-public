import Foundation

class NotificationFactory {
    static func stub(
        name: NSNotification.Name = NSNotification.Name("fakeName"),
        object: Any? = nil
    ) -> NSNotification {
        NSNotification(name: name, object: object)
    }
}
