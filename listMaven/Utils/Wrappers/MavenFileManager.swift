import Foundation

protocol MavenFileManagerProtocol {
    func fileExists(
        atPath path: String,
        isDirectory: Bool
    ) -> Bool

    func fileExists(
        atPath path: String
    ) -> Bool

    func contents(
        atPath path: String
    ) -> Data?

    func contentsOfDirectory(
        at url: URL,
        includingPropertiesForKeys keys: [URLResourceKey]?,
        options mask: FileManager.DirectoryEnumerationOptions
    ) throws -> [URL]

    func createFile(
        atPath path: String,
        contents data: Data?,
        attributes attr: [FileAttributeKey: Any]?
    ) -> Bool

    func createDirectory(
        at url: URL,
        withIntermediateDirectories createIntermediates: Bool,
        attributes: [FileAttributeKey: Any]?
    ) throws

    func removeItem(
        at URL: URL
    ) throws

    func urls(
        for directory: FileManager.SearchPathDirectory,
        in domainMask: FileManager.SearchPathDomainMask
    ) -> [URL]
}

class MavenFileManager: MavenFileManagerProtocol {
    // MARK: - Init
    init() { }

    // MARK: - Private properties

    var fileManager = FileManager.default

    func fileExists(
        atPath path: String,
        isDirectory: Bool
    ) -> Bool {
        var isDir = ObjCBool(isDirectory)
        return fileManager.fileExists(atPath: path, isDirectory: &isDir)
    }

    func fileExists(
        atPath path: String
    ) -> Bool {
        fileManager.fileExists(atPath: path)
    }

    func contents(
        atPath path: String
    ) -> Data? {
        fileManager.contents(atPath: path)
    }

    func contentsOfDirectory(
        at url: URL,
        includingPropertiesForKeys keys: [URLResourceKey]?,
        options mask: FileManager.DirectoryEnumerationOptions
    ) throws -> [URL] {
        try fileManager.contentsOfDirectory(
            at: url,
            includingPropertiesForKeys: keys,
            options: mask)
    }

    func createFile(
        atPath path: String,
        contents data: Data?,
        attributes attr: [FileAttributeKey: Any]?
    ) -> Bool {
        fileManager.createFile(
            atPath: path,
            contents: data,
            attributes: attr)
    }

    func createDirectory(
        at url: URL,
        withIntermediateDirectories createIntermediates: Bool,
        attributes attr: [FileAttributeKey: Any]?
    ) throws {
        try fileManager.createDirectory(
            at: url,
            withIntermediateDirectories: createIntermediates,
            attributes: attr)
    }

    func removeItem(
        at url: URL
    ) throws {
        try fileManager.removeItem(at: url)
    }

    func urls(
        for directory: FileManager.SearchPathDirectory,
        in domainMask: FileManager.SearchPathDomainMask
    ) -> [URL] {
        fileManager.urls(for: directory, in: domainMask)
    }
}
