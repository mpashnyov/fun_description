Pod::Spec.new do |s|

  s.name         = "TestLibical"
  s.version      = "2.0.0.r6"
  s.summary      = "implementation of iCalendar protocols and data formats"
  s.license      = { :type => 'http://www.mozilla.org/MPL/1.0 or http://www.gnu.org/licenses/lgpl-2.1.txt', :text => '' }
  s.homepage     = 'https://git.libical.com/lib/rdlibical'

  s.authors      = { "Allen Winter" => "allen.winter@kdab.com"}
  
  s.platforms    = { :ios => '8.0', :osx => '10.10' }
  
  s.source       = { :git => "https://git.libical.com/lib/libical", :commit => "e3509fc9652f45b939d2c968771a84c9730ff37d" }
  s.source_files  = "*.{h,c}"
  s.public_header_files = ["ical.h", "libical_ical_export.h"]
  s.xcconfig      = { 'GCC_PREPROCESSOR_DEFINITIONS' => 'HAVE_CONFIG_H=1 PACKAGE_DATA_DIR="\"/usr/share\""' }
  
  s.requires_arc = false
end
