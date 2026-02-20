#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html
#
Pod::Spec.new do |s|
  s.name             = 'flutter_webrtc'
  s.version          = '1.2.0'
  s.summary          = 'Flutter WebRTC plugin for iOS.'
  s.description      = <<-DESC
A new flutter plugin project.
                       DESC
  s.homepage         = 'https://github.com/cloudwebrtc/flutter-webrtc'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'CloudWebRTC' => 'duanweiwei1982@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.public_header_files = 'Classes/**/*.h'
  s.dependency 'Flutter'
  s.dependency 'WebRTC-SDK', '125.6422.04'
  s.ios.deployment_target = '15.6'
  s.static_framework = true
  s.pod_target_xcconfig = {
    'CLANG_CXX_LANGUAGE_STANDARD' => 'c++17',
    'USER_HEADER_SEARCH_PATHS' => 'Classes/**/*.h',
    'ENABLE_BITCODE' => 'NO',
    'GCC_PREPROCESSOR_DEFINITIONS' => 'WEBRTC_POSIX=1 WEBRTC_MAC=1',
    'OTHER_CPLUSPLUSFLAGS' => '-DWEBRTC_POSIX -std=c++17',
    'CLANG_ALLOW_NON_MODULAR_INCLUDES_IN_FRAMEWORK_MODULES' => 'YES',
    'DEFINES_MODULE' => 'YES'
  }
  s.libraries = 'c++'
  s.frameworks = ['AVFoundation', 'AudioToolbox', 'CoreAudio', 'CoreMedia', 'CoreVideo']
end
