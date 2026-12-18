@testable import listMaven

class FakeMavenUserDefaults: MavenUserDefaultsProtocol {
    var getObjectCapturedWithKeyParam: [MavenUserDefaults.Key] = []
    
    // consider making dictionary
    var getObjectStubReturnValueForKey: [(key: MavenUserDefaults.Key, value: Any?)?] = []

    func getObject(forKey key: MavenUserDefaults.Key) -> Any? {
        getObjectCapturedWithKeyParam.append(key)
        return getObjectStubReturnValueForKey.first { $0?.key == key }??.value
    }
    
    var getBoolCapturedWithKeyParam: MavenUserDefaults.Key?
    var getBoolStubReturnValue: Bool?
    
    func getBool(forKey key: MavenUserDefaults.Key) -> Bool {
        getBoolCapturedWithKeyParam = key
        return getBoolStubReturnValue ?? false
    }
    
    func getBool(forKey key: String) -> Bool {
        false
    }

    var setObjectCapturedValueParam: Any?
    var setObjectCapturedWithKeyParam: MavenUserDefaults.Key?

    func setObject(_ value: Any?, forKey key: MavenUserDefaults.Key) {
        setObjectCapturedValueParam = value
        setObjectCapturedWithKeyParam = key
    }

    func setObject(_ value: Any?, forKey key: String) { }
}
