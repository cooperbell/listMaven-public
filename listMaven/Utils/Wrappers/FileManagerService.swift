import Foundation

protocol FileManagerServiceProtocol {
    static var shared: FileManagerServiceProtocol { get set }

    func store<T: Encodable>(
        _ object: T,
        toDirectory directory: String?,
        withName fileName: String,
        withExtension pathExtension: String?
    ) throws

    func retrieve<T: Decodable>(
        _ fileName: String,
        as type: T.Type
    ) throws -> T?

    func retrieveAllListFiles<T: Decodable>(
        fromDirectory directory: String?,
        withExtension pathExtension: String,
        as type: T.Type
    ) throws -> [T]

    func remove(
        fromDirectory directory: String?,
        fileName: String,
        withExtension pathExtension: String?
    ) throws

    func clear() throws

    func fileExists(_ fileName: String) throws -> Bool

    func removeDirectory(_ directory: String) throws
}

enum FileManagerError: Error {
    case storeError(String)
    case retrieveError(String)
    case couldNotCreateURL(String)
    case removeError(String)
    case fileExistsError(String)
    case clearError(String)
}

class FileManagerService: FileManagerServiceProtocol {
    // MARK: - Init

    private init() {
        let url = try? getURL().absoluteString
        print("(\(String(describing: type(of: self)))) - URL path: \(url ?? "nil")")
    }

    // MARK: - Private properties

    static var shared: FileManagerServiceProtocol = FileManagerService()

    var fileManager: MavenFileManagerProtocol = MavenFileManager()

    private enum Action {
        case store
        case retrieve
        case remove
        case custom(String)

        var rawValue: String {
            switch self {
            case let .custom(str):
                return str
            default:
                return "\(self)"
            }
        }
    }

    // MARK: - Public Methods

    func store<T: Encodable>(
        _ object: T,
        toDirectory directory: String? = nil,
        withName fileName: String,
        withExtension pathExtension: String? = nil
    ) throws {
        var url: URL
        do {
            url = try getURL()
            if let directory = directory {
                url = url.appendingPathComponent(directory, isDirectory: true)
                if !fileManager.fileExists(atPath: url.path, isDirectory: true) {
                    let msg = "File does not exist at path. Creating..."
                    logAction(.custom(msg), path: url.path)
                    try fileManager.createDirectory(
                        at: url,
                        withIntermediateDirectories: false,
                        attributes: nil)
                }
                url = url.appendingPathComponent(fileName, isDirectory: false)
            } else {
                url = try getURL().appendingPathComponent(fileName, isDirectory: false)
            }

            if let pathExtension = pathExtension {
                url = url.appendingPathExtension(pathExtension)
            }
        } catch FileManagerError.couldNotCreateURL(let directory) {
            throw FileManagerError.storeError("could not create URL in \(directory)")
        }

        let encoder = JSONEncoder()
        do {
            let data = try encoder.encode(object)
            if fileManager.fileExists(atPath: url.path) {
                try fileManager.removeItem(at: url)
            }
            _ = fileManager.createFile(atPath: url.path, contents: data, attributes: nil)
            logAction(.store, path: url.path)
        } catch {
            throw FileManagerError.storeError(error.localizedDescription)
        }
    }

    func retrieve<T: Decodable>(
        _ fileName: String,
        as type: T.Type
    ) throws -> T? {
        var url: URL
        do {
            url = try getURL().appendingPathComponent(fileName, isDirectory: false)
        } catch FileManagerError.couldNotCreateURL(let directory) {
            throw FileManagerError.couldNotCreateURL(directory)
        }
        let path = url.path
        if !fileManager.fileExists(atPath: path) {
            let msg = "File does not exist at path. Creating..."
            logAction(.custom(msg), path: path)
            _ = fileManager.createFile(
                atPath: path,
                contents: nil,
                attributes: nil)
            return nil
        }

        if let data = fileManager.contents(atPath: path) {
            logAction(.retrieve, path: path)
            let decoder = JSONDecoder()
            do {
                let model = try decoder.decode(type, from: data)
                return model
            } catch {
                logAction(.custom("unable to decode data"), path: path)
                return nil
            }
        } else {
            return nil
        }
    }

    func remove(
        fromDirectory directory: String? = nil,
        fileName: String,
        withExtension pathExtension: String? = nil
    ) throws {
        var url: URL
        do {
            if let directory = directory {
                url = try getURL().appendingPathComponent(directory, isDirectory: true)
                if !fileManager.fileExists(atPath: url.path, isDirectory: true) {
                    return
                }
                url = url.appendingPathComponent(fileName, isDirectory: false)
            } else {
                url = try getURL().appendingPathComponent(fileName, isDirectory: false)
            }
            if let pathExtension = pathExtension {
                url = url.appendingPathExtension(pathExtension)
            }
        } catch FileManagerError.couldNotCreateURL(let directory) {
            throw FileManagerError.removeError("could not create URL in \(directory)")
        }

        if fileManager.fileExists(atPath: url.path) {
            do {
                try fileManager.removeItem(at: url)
                logAction(.remove, path: url.path)
            } catch {
                throw FileManagerError.removeError(error.localizedDescription)
            }
        }
    }

    // TODO: change from all-or-nothing to getting every list it can
    func retrieveAllListFiles<T: Decodable>(
        fromDirectory directory: String? = nil,
        withExtension pathExtension: String,
        as type: T.Type
    ) throws -> [T] {
        var url: URL
        do {
            url = try getURL()
            if let directory = directory {
                url = url.appendingPathComponent(directory, isDirectory: true)
                if !fileManager.fileExists(atPath: url.path, isDirectory: true) {
                    let msg = "Directory does not exist. Creating..."
                    logAction(.custom(msg), path: url.path)
                    try fileManager.createDirectory(
                        at: url,
                        withIntermediateDirectories: false,
                        attributes: nil)
                }
            }
        } catch FileManagerError.couldNotCreateURL(let directory) {
            let msg = "Error: could not create URL in \(directory)"
            let error = FileManagerError.clearError(msg)
            logAction(.custom(msg), path: nil)
            throw error
        }

        do {
            let contents = try fileManager.contentsOfDirectory(
                at: url,
                includingPropertiesForKeys: nil,
                options: [])
            let listFiles: [URL] = contents.filter { $0.pathExtension == pathExtension }
            let decoder = JSONDecoder()
            return try listFiles.compactMap { (url: URL) -> T? in
                if let data = fileManager.contents(atPath: url.path) {
                    do {
                        let model = try decoder.decode(type, from: data)
                        return model
                    } catch {
                        let msg = "Error: Unable to decode data."
                        logAction(.custom(msg), path: url.path)
                        throw FileManagerError.retrieveError("unable to decode data at \(url.path)")
                    }
                }
                return nil
            }
        } catch {
            let msg = "Error: \(error.toString)"
            logAction(.custom(msg), path: url.path)
            throw FileManagerError.clearError(error.toString)
        }
    }

    func clear() throws {
        var url: URL
        do {
            url = try getURL()
        } catch FileManagerError.couldNotCreateURL(let directory) {
            throw FileManagerError.clearError("could not create URL in \(directory)")
        }

        do {
            let contents = try fileManager.contentsOfDirectory(
                at: url,
                includingPropertiesForKeys: nil,
                options: [])
            for fileUrl in contents {
                try fileManager.removeItem(at: fileUrl)
            }
        } catch {
            throw FileManagerError.clearError(error.localizedDescription)
        }
    }

    func fileExists(_ fileName: String) throws -> Bool {
        do {
            let url = try getURL().appendingPathComponent(fileName, isDirectory: false)
            return fileManager.fileExists(atPath: url.path)
        } catch FileManagerError.couldNotCreateURL(let directory) {
            throw FileManagerError.fileExistsError("could not create URL in \(directory)")
        }
    }

    func removeDirectory(_ directory: String) throws {
        do {
            let url = try getURL().appendingPathComponent(directory, isDirectory: true)
            try fileManager.removeItem(at: url)
        } catch FileManagerError.couldNotCreateURL(let directory) {
            throw FileManagerError.fileExistsError("could not create URL in \(directory)")
        } catch {
            throw FileManagerError.removeError(error.toString)
        }
    }

    // MARK: - Private functions

    private func getURL() throws -> URL {
        guard let url = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
            throw FileManagerError.couldNotCreateURL("")
        }
        return url
    }

    private func logAction(_ action: Action, path: String?) {
        let prefix = "(\(String(describing: type(of: self)))) - "
        var infix: String
        switch action {
        case let .custom(str):
            infix = str
        default:
            infix = "\(action.rawValue)"
        }
        let suffix = " on path \(parseRelativePath(path) ?? "nil")"

        print(prefix + infix + suffix)
    }

    private func parseRelativePath(_ fullPath: String?) -> String? {
        let pattern = "(?<=\\/Documents).*"
        return fullPath?.regexGetFirstMatch(pattern: pattern)
    }
}
