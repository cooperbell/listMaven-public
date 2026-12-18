import Foundation
import UIKit

protocol MavenNotificationDataProtocol {
    var title: String { get }
    var leftView: UIView? { get }
    var mavenImage: MavenImageProtocol { get set }
}
