import Foundation

enum ListViewModelError: Error {
    case general(String)
    case dynamicLinkCreationError(String)
}
