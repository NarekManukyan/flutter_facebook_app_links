#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#
Pod::Spec.new do |s|
  s.name             = 'flutter_facebook_app_links'
  s.version          = '3.2.0'
  s.summary          = 'A Flutter plugin to catch deferred deep links from Facebbok ads with FB App Links SDK.'
  s.description      = <<-DESC
Flutter plugin for Facebook App Links SDK
                       DESC
  s.homepage         = 'https://imwatching.app'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Marco Nicotra' => 'm26.nicotra@gmail.com' }
  s.source           = { :path => '.' }
  # Shared source layout so the same Swift lives under both CocoaPods and SwiftPM.
  s.source_files = 'flutter_facebook_app_links/Sources/flutter_facebook_app_links/**/*.swift'
  s.dependency 'Flutter'
  s.dependency 'FBSDKCoreKit', '~> 18.0'
  s.swift_version       = '5.9'

  s.ios.deployment_target = '12.0'
end

