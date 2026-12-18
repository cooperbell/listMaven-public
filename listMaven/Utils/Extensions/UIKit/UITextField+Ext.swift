import Foundation
import UIKit

extension UITextField {
    @IBInspectable var doneAccessory: Bool {
        get {
            return self.doneAccessory
        }
        set (hasDone) {
            if hasDone {
                addDoneButtonOnKeyboard()
            }
        }
    }

    private func addDoneButtonOnKeyboard() {
        let flexSpace = UIBarButtonItem(
            barButtonSystemItem: .flexibleSpace,
            target: nil,
            action: nil)

        let doneBarButtonItem = UIBarButtonItem(
            title: "Done",
            style: .done,
            target: self,
            action: #selector(doneButtonAction))
        doneBarButtonItem.tintColor = .mavenGreen

        let frame = CGRect.init(x: 0, y: 0, width: UIScreen.main.bounds.width, height: 50)
        let toolbar = UIToolbar(frame: frame)
        toolbar.barStyle = .default
        toolbar.items = [flexSpace, doneBarButtonItem]
        toolbar.sizeToFit()

        inputAccessoryView = toolbar
    }

    @objc func doneButtonAction() {
        resignFirstResponder()
    }
}
