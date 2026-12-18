import Foundation

enum MoreSectionRowType: CaseIterable {
    case about
    case contactUs
    case leaveReview
    case inviteFriends

    var displayValue: String {
        switch self {
        case .about:
            return "About"
        case .contactUs:
            return "Contact us"
        case .leaveReview:
            return "Leave a review"
        case .inviteFriends:
            return "Invite your friends"
        }
    }
}
