require "json"
require_relative "ios/compdfkit_spm"

package = JSON.parse(File.read(File.join(__dir__, "package.json")))

Pod::Spec.new do |s|
  s.name         = "react-native-compdfkit-pdf"
  s.version      = package["version"]
  s.summary      = package["description"]
  s.homepage     = package["homepage"]
  s.license      = package["license"]
  s.authors      = package["author"]

  s.platforms    = { :ios => [Gem::Version.new("15.0"), Gem::Version.new(min_ios_version_supported)].max.to_s }
  s.source       = { :git => "https://github.com/ComPDFKit/compdfkit-pdf-sdk-react-native.git", :tag => "#{s.version}" }

  s.source_files = "ios/**/*.{h,m,mm,swift}"

  s.libraries    = "z", "c++"
  s.frameworks   = "QuartzCore", "CoreMedia", "MediaPlayer", "AVFoundation",
                   "CoreGraphics", "Foundation", "MobileCoreServices",
                   "SystemConfiguration", "UIKit"

  # Resolve ComPDFKit & ComPDFKit_Tools via Swift Package Manager (single product "ComPDFKit").
  compdfkit_spm_activate!(s, version: package["version"])
  # React Native >= 0.71 provides this helper; it wires the dependencies required by the New Architecture.
  install_modules_dependencies(s)
end
