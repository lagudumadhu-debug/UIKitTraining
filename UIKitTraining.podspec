Pod::Spec.new do |spec|
  spec.name         = "UIKitTraining"
  spec.version      = "1.0.0"
  spec.summary      = "A training library containing API services and user list views."
  spec.description  = "A longer description of UIKitTraining for learning UIKit patterns."
  spec.homepage     = "https://github.com/lagudumadhu-debug/UIKitTraining"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author       = { "Lagudu Sree Madhu Kiran" => "[EMAIL_ADDRESS]" }
  
  # Specify the platform and deployment target
  spec.ios.deployment_target = "13.0"
  spec.swift_version = "5.0"

  # The location of the source code (typically a Git repository)
  spec.source       = { :git => "https://github.com/lagudumadhu-debug/UIKitTraining.git", :tag => "#{spec.version}" }

  # The source files that should be included in the Pod
  spec.source_files  = "UIKitTraining/**/*.{swift}"

  # Any framework or system dependencies
  # spec.frameworks = "UIKit", "Foundation"
end
