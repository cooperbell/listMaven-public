use_frameworks!
inhibit_all_warnings!

target 'listMaven' do
  pod 'SwiftLint'
  pod 'Mixpanel-swift'
  pod 'Firebase/Analytics'
  pod 'Firebase/DynamicLinks'
  pod 'CryptoSwift', '~> 1.3.8'
  pod 'PorterStemmer2'
  pod 'NotificationBannerSwift'
  pod 'RealmSwift'
  pod 'NVActivityIndicatorView'
  pod 'GoogleSignIn'
  pod 'Toast-Swift', '~> 5.0.1'
  pod 'FirebaseRemoteConfig'
  pod 'DatadogSDK'
  pod 'FirebaseCrashlytics'

  plugin 'cocoapods-keys', {
      :project => "listMaven",
      :target => ["listMaven"],
      :keys => [
        "mixpanelAPIToken",
        "mixpanelAPITokenDev",
        "aesKeySendList",
        "aesIVSendList",
        "datadogClientToken"
    ]}
  
  target 'listMavenTests' do
    inherit! :search_paths
    pod 'Quick', '~> 5.0.1'
    pod 'Nimble'
  end
end

post_install do |installer|
 installer.pods_project.targets.each do |target|
  target.build_configurations.each do |config|
   config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '12.0'
  end
 end
end
