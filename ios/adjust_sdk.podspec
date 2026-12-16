adjust_ios_sdk_version = '5.9.0'

# Flutter reads this file only when Swift Package Manager is off for the app
# CocoaPods trunk is read-only since 2nd December 2026, so this native iOS SDK version is not published there
unless $AdjustFlutterCocoaPodsReminderShown
  $AdjustFlutterCocoaPodsReminderShown = true
  Pod::UI.warn "adjust_sdk: the native iOS SDK is resolved through CocoaPods. " \
               "Adjust #{adjust_ios_sdk_version} is not on CocoaPods trunk, so make sure that your Podfile has this line: " \
               "pod 'Adjust', :git => 'https://github.com/adjust/ios_sdk.git', :tag => 'v#{adjust_ios_sdk_version}'"
end

Pod::Spec.new do |s|
  s.name                  = 'adjust_sdk'
  s.version               = '5.9.0'
  s.summary               = 'Adjust Flutter SDK for iOS platform'
  s.description           = <<-DESC
                            Adjust Flutter SDK for iOS platform.
                            DESC
  s.homepage              = 'http://www.adjust.com'
  s.license               = { :file => '../LICENSE' }
  s.author                = { 'Adjust' => 'sdk@adjust.com' }
  s.source                = { :path => '.' }
  s.source_files          = 'adjust_sdk/Sources/adjust_sdk/**/*'
  s.public_header_files   = 'adjust_sdk/Sources/adjust_sdk/include/**/*.h'
  s.ios.deployment_target = '12.0'

  s.dependency 'Flutter'
  s.dependency 'Adjust', adjust_ios_sdk_version
end
