# Uncomment the next line to define a global platform for your project
 platform :ios, '16.0'

target 'TestDescription' do
  # Uncomment the next line if you're using Swift or would like to use dynamic frameworks
  use_frameworks!

  pod 'TestLibical', :path => "test-libical"
  target 'TestDescriptionTests' do
    inherit! :search_paths
    # Pods for testing
  end
  

end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings["IPHONEOS_DEPLOYMENT_TARGET"] = "16.0"
    end
  end
end
