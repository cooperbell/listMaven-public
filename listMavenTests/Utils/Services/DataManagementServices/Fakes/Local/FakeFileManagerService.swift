@testable import listMaven

class FakeFileManagerService: FileManagerServiceProtocol {
    static var shared: FileManagerServiceProtocol = FakeFileManagerService()
    var storeCapturedObjectParam: Any?
    var storeCapturedDirParam: String?
    var storeCapturedWithNameParam: String?
    var storeCapturedWithExtParam: String?
    var storeStubThrowError = false
    
    func store<T: Encodable>(
        _ object: T,
        toDirectory directory: String?,
        withName fileName: String,
        withExtension pathExtension: String?
    ) throws {
        storeCapturedObjectParam = object
        storeCapturedDirParam = directory
        storeCapturedWithNameParam = fileName
        storeCapturedWithExtParam = pathExtension
        
        if storeStubThrowError {
            throw FakeError.fakeError
        }
    }
    
    var retrieveCapturedFileNameParam: String?
    var retrieveCapturedTypeParam: Any?
    var retrieveStubReturnValue: Any?
    var retrieveStubThrowError = false
    
    func retrieve<T: Decodable>(
        _ fileName: String,
        as type: T.Type
    ) throws -> T? {
        retrieveCapturedFileNameParam = fileName
        retrieveCapturedTypeParam = type
        
        if retrieveStubThrowError {
            throw FakeError.fakeError
        }
        return retrieveStubReturnValue as? T
    }
    
    var retrieveAllListFilesCapturedFromDirParam: String?
    var retrieveAllListFilesCapturedWithExtParam: String?
    var retrieveAllListFilesCapturedTypeParam: Any?
    var retrieveAllListFilesStubThrowError: Error?
    var retrieveAllListFilesStubReturnValue: [Any]?
    
    func retrieveAllListFiles<T: Decodable>(
        fromDirectory directory: String?,
        withExtension pathExtension: String,
        as type: T.Type
    ) throws -> [T] {
        retrieveAllListFilesCapturedFromDirParam = directory
        retrieveAllListFilesCapturedWithExtParam = pathExtension
        retrieveAllListFilesCapturedTypeParam = type
        
        if let errorToThrow = retrieveAllListFilesStubThrowError {
            throw errorToThrow
        }
        
        if let retrieveAllListFilesStubReturnValue = retrieveAllListFilesStubReturnValue as? [List] {
            return retrieveAllListFilesStubReturnValue as! [T]
        }
        
        return []
    }
    
    var removeCapturedFromDirParam: String?
    var removeCapturedFileNameParam: String?
    var removeCapturedWithExtParam: String?
    var removeStubThrowError = false

    func remove(
        fromDirectory directory: String?,
        fileName: String,
        withExtension pathExtension: String?
    ) throws {
        removeCapturedFromDirParam = directory
        removeCapturedFileNameParam = fileName
        removeCapturedWithExtParam = pathExtension
        
        if removeStubThrowError {
            throw FakeError.fakeError
        }
    }
    
    var clearCalled = false
    var clearStubThrowError = false
    
    func clear() throws {
        clearCalled = true
        if clearStubThrowError {
            throw FakeError.fakeError
        }
    }

    var fileExistsCapturedFileNameParam: String?
    var fileExistsStubReturnValue = false
    var fileExistsStubThrowError = false
    
    func fileExists(_ fileName: String) throws -> Bool {
        fileExistsCapturedFileNameParam = fileName
        if fileExistsStubThrowError {
            throw FakeError.fakeError
        }
        return fileExistsStubReturnValue
    }

    var removeDirectoryCapturedDirParam: String?
    var removeDirectoryStubThrowError = false
    
    func removeDirectory(_ directory: String) throws {
        removeDirectoryCapturedDirParam = directory
        
        if removeDirectoryStubThrowError {
            throw FakeError.fakeError
        }
    }
}
