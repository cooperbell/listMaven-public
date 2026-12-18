import Foundation
import Mixpanel
import Keys

class MavenMixpanel {
    // MARK: - Static Properties

    static var shared: MavenMixpanel?

    class func configure() {
        shared = MavenMixpanel()
    }

    // MARK: - Init

    init() {
        var token: String
        #if DEBUG
        token = keys.mixpanelAPITokenDev
        #else
        token = keys.mixpanelAPIToken
        #endif
        Mixpanel.initialize(token: token)
    }

    // MARK: - Private properties

    private let keys = ListMavenKeys()

    // MARK: - Public methods

    func trackEvent(
        event: Event,
        data: Any? = nil
    ) {
        let props = event.getPropertiesFrom(data)
        track(event, props: props)
    }

    func trackPageView(_ vc: UIViewController) {
        let event = Event.pageView
        let vcName = String(describing: type(of: vc))
        let props = ["ViewController": vcName]

        track(event, props: props)
    }

    // MARK: - Private methods

    private func track(
        _ event: Event,
        props: Properties? = nil
    ) {
        Mixpanel.mainInstance().track(
            event: event.toString,
            properties: props)
    }
}
