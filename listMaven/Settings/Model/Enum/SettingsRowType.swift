import Foundation

enum SettingsRowType: Equatable {
    case header(SettingsSectionType)
    case profile(ProfileSectionRowType)
    case general(GeneralSectionRowType)
    case more(MoreSectionRowType)
    case appInfo
}
