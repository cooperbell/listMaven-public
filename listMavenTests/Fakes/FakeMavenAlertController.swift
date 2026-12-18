import Foundation
import UIKit

@testable import listMaven

class FakeMavenAlertController: MavenAlertControllerProtocol {
    var showOkayAlertCapturedFromParam: UIViewController?
    var showOkayAlertCapturedTitleParam: String?
    var showOkayAlertCapturedMessageParam: String?

    func showOkayAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        completion: (() -> Void)?
    ) {
        showOkayAlertCapturedFromParam = vc
        showOkayAlertCapturedTitleParam = title
        showOkayAlertCapturedMessageParam = message
    }
    
    var showConfirmCancelAlertCapturedFromParam: UIViewController?
    var showConfirmCancelAlertCapturedTitleParam: String?
    var showConfirmCancelAlertCapturedMessageParam: String?
    var showConfirmCancelAlertStubCompletion: Bool?
    
    func showConfirmCancelAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        completion: @escaping (Bool) -> Void
    ) {
        showConfirmCancelAlertCapturedFromParam = vc
        showConfirmCancelAlertCapturedTitleParam = title
        showConfirmCancelAlertCapturedMessageParam = message
        completion(showConfirmCancelAlertStubCompletion ?? false)
    }

    func showMultiOptionAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        options: [listMaven.AlertOption]
    ) {}

    var showNumericTextfieldAlertCapturedFromParam: UIViewController?
    var showNumericTextfieldAlertCapturedTitleParam: String?
    var showNumericTextfieldAlertCapturedMessageParam: String?
    var showNumericTextfieldAlertCapturedDefaultValueParam: Int?
    var showNumericTextfieldAlertStubCompletion: Int?

    func showNumericTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        defaultValue: Int?,
        completion: @escaping (Int?) -> Void
    ) {
        showNumericTextfieldAlertCapturedFromParam = vc
        showNumericTextfieldAlertCapturedTitleParam = title
        showNumericTextfieldAlertCapturedMessageParam = message
        showNumericTextfieldAlertCapturedDefaultValueParam = defaultValue
        completion(showNumericTextfieldAlertStubCompletion ?? 0)
    }

    var showTextfieldAlertCapturedFromParam: UIViewController?
    var showTextfieldAlertCapturedTitleParam: String?
    var showTextfieldAlertCapturedMessageParam: String?
    var showTextfieldAlertCapturedDefaultTextParam: String?
    var showTextfieldAlertStubCompletion: String?
    
    func showTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        defaultText: String?,
        completion: @escaping (String?) -> Void
    ) {
        showTextfieldAlertCapturedFromParam = vc
        showTextfieldAlertCapturedTitleParam = title
        showTextfieldAlertCapturedMessageParam = message
        showTextfieldAlertCapturedDefaultTextParam = defaultText
        completion(showTextfieldAlertStubCompletion ?? "")
    }

    func showActionSheet(
        from vc: UIViewController,
        title: String?,
        actions: [UIAlertAction]
    ) { }

    func showTextfieldAlert(
        from vc: UIViewController,
        title: String,
        message: String?,
        configurationHandler: @escaping (UITextField) -> Void,
        completion: @escaping (String?) -> Void
    ) {}
}
