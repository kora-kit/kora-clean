Pod::Spec.new do |s|
  s.name             = 'brick_clean_media'
  s.version          = '0.0.1'
  s.summary          = "Brick Clean's own platform media adapters."
  s.description      = <<-DESC
Video frames and conversions for Brick Clean.
                       DESC
  s.homepage         = 'https://github.com/Puvistyne-tech/brick-clean'
  s.license          = { :type => 'MIT OR Apache-2.0', :file => '../LICENSE-MIT' }
  s.author           = { 'Brick' => 'brick' }
  s.source           = { :path => '.' }
  s.source_files = 'brick_clean_media/Sources/brick_clean_media/**/*.swift'
  s.resource_bundles = { 'brick_clean_media_privacy' => ['brick_clean_media/Sources/brick_clean_media/PrivacyInfo.xcprivacy'] }
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'

end
