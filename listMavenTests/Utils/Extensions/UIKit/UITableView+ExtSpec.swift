import Quick
import Nimble
import Foundation

@testable import listMaven

class UITableViewExtensionSpec: QuickSpec {
    override func spec() {
        describe("addFooterLineView") {
            var tableView: UITableView!
            beforeEach {
                tableView = UITableView()
                tableView.addFooterLineView()
            }
            
            it("contains a footer view") {
                let actual = tableView.tableFooterView
                expect(actual).toNot(beNil())
            }
            
            it("defaults the height to 1") {
                let actual = tableView.tableFooterView?.frame.height
                let expected: CGFloat = 1
                
                expect(actual) == expected
            }
            
            it("defaults the background color to systemGray4") {
                let actual = tableView.tableFooterView?.backgroundColor?.cgColor
                let expected = UIColor.systemGray4.cgColor
                
                expect(actual) == expected
            }
        }
    }
}
