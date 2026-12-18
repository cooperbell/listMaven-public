import Foundation
import Datadog
import Keys

protocol MavenLoggerProtocol {
    func log(_ logLevel: listMaven.LogLevel, message: String, error: Error?)
}

class MavenLogger {
    // MARK: - Static properties

    static let shared = MavenLogger()

    // MARK: - Private properties

    private var logger: Logger?

    private var environment: String = {
        #if DEBUG
        return "Development"
        #else
        return "Production"
        #endif
    }()

    private var sendLogsToDatadog: Bool = {
        #if DEBUG
        return false
        #else
        return false
        #endif
    }()

    private let keys = ListMavenKeys()

    // MARK: - Init

    init() {
        if sendLogsToDatadog {
            let config = Datadog.Configuration
                .builderUsing(clientToken: keys.datadogClientToken, environment: environment)
                .set(serviceName: "listMaven")
                .set(endpoint: .us1)
                .build()

            Datadog.initialize(
                appContext: .init(),
                trackingConsent: .granted,
                configuration: config)

            logger = .builder
                .printLogsToConsole(true)
                .sendLogsToDatadog(sendLogsToDatadog)
                .build()
        }
    }

    // MARK: - Public methods

    func log(_ logLevel: listMaven.LogLevel, message: String, error: Error? = nil, attributes: [AttributeKey: AttributeValue]? = nil) {
        if sendLogsToDatadog {
            switch logLevel {
            case .debug:
                logger?.debug(message, error: error, attributes: attributes)
            case .info:
                logger?.info(message, error: error, attributes: attributes)
            case .notice:
                logger?.notice(message, error: error, attributes: attributes)
            case .warn:
                logger?.warn(message, error: error, attributes: attributes)
            case .error:
                logger?.error(message, error: error, attributes: attributes)
            case .critical:
                logger?.critical(message, error: error, attributes: attributes)
            }
        } else {
            let logStatement = "\(Date()) [\(logLevel.rawValue.uppercased())]: \(message)"
            print(logStatement)
        }
    }
}

enum LogLevel: String {
    case debug
    case info
    case notice
    case warn
    case error
    case critical
}

extension MavenLoggerProtocol {
    func log(_ logLevel: listMaven.LogLevel, message: String, error: Error? = nil) {
        let msg = buildMessage(message)
        let attributes = buildAttributes()

        MavenLogger.shared.log(logLevel, message: msg, error: error, attributes: attributes)
    }

    private func buildMessage(_ message: String) -> String {
        let prefix = "(\(className)) - "
        return prefix + message
    }

    private func buildAttributes() -> [AttributeKey: AttributeValue] {
        let clientId = MavenUIDevice().clientID
        let realmUserId = RealmAppManager.shared.currentUserId
        let realmEnabled = FeatureFlags.realmEnabled

        return [
            "file": className,
            "client_id": clientId,
            "realm_enabled": realmEnabled,
            "realm_user_id": realmUserId
        ]
    }

    private var className: String {
        String(describing: type(of: self))
    }
}
