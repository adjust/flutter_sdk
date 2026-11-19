Pod::Spec.new do |s|
  s.name                  = 'adjust_sdk_google_odm'
  s.version               = '5.8.2'
  s.summary               = 'Adjust Google On-Device Conversion Measurement plugin for Flutter'
  s.description           = <<-DESC
                            Adjust Google On-Device Conversion Measurement plugin for Flutter.
                            DESC
  s.homepage              = 'https://github.com/adjust/flutter_sdk'
  s.license               = { :type => 'MIT' }
  s.author                = { 'Adjust' => 'sdk@adjust.com' }
  s.source                = { :path => '.' }
  s.source_files          = 'adjust_sdk_google_odm/Sources/cocoapods/**/*'
  s.ios.deployment_target = '12.0'

  s.dependency 'Flutter'
  s.dependency 'Adjust/AdjustGoogleOdmPlugin', '5.8.2'
  s.dependency 'GoogleAdsOnDeviceConversion', '3.0.0'
end
