import UIKit

extension UIAlertController {
    typealias AlertHandler = @convention(block) (UIAlertAction) -> Void

    func tapButton(title: String) {
        guard
            let action = actions.first(where: {$0.title == title}),
            let block = action.value(forKey: "handler")
        else {
            return
            
        }
        let handler = unsafeBitCast(block as AnyObject, to: AlertHandler.self)
        handler(action)
    }
}

extension UITableViewCell {
    static func newInstance<T: UITableViewCell>() -> T {
        let name = String(describing: self)
        let nib = UINib(nibName: name, bundle: nil)
        return nib
            .instantiate(withOwner: nil, options: nil)
            .first as! T
    }
}

extension UITableViewHeaderFooterView {
    static func newInstance<T: UITableViewHeaderFooterView>() -> T {
        let name = String(describing: self)
        let nib = UINib(nibName: name, bundle: nil)
        return nib
            .instantiate(withOwner: nil, options: nil)
            .first as! T
    }
}

extension UICollectionViewCell {
    static func newInstance<T: UICollectionViewCell>() -> T {
        let name = String(describing: self)
        let nib = UINib(nibName: name, bundle: nil)
        return nib
            .instantiate(withOwner: nil, options: nil)
            .first as! T
    }
}
