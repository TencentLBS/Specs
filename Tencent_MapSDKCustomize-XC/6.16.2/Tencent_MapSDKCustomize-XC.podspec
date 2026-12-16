Pod::Spec.new do |s|
    s.name             = 'Tencent_MapSDKCustomize-XC'
    s.version          = '6.16.2'
    s.summary          = 'Tencent iOS map SDK'
    s.homepage         = 'https://lbs.qq.com/mobile/iOSMapSDK/mapGuide/summary'
    s.license          = { :type => 'MIT' }
    s.author           = { 'TencentLBS' => 'tencentlbspod@outlook.com'  }
        s.source           = {
      :http => 'https://framework-70105.njc.vod.tencent-cloud.com/map/result/QMapKitCustomize_xc_6.16.2-1797420774.zip',
      :sha256 => 'ea09af224f992cbb6089cf7ad3a3fda971dfa38f47caf1b8d891b4402e354fbe'
    }

    s.ios.deployment_target = '12.0'

   s.vendored_frameworks = "QMapKit.xcframework"
   s.resource = "QMapKit.xcframework/ios-arm64/QMapKit.framework/QMapKit.bundle"
    
  
  s.libraries = [ 'z', 'c++', 'sqlite3.0' ]
    s.frameworks = 'UIKit', 'Foundation'
    s.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '-lObjC' }

  s.dependency 'Tencent-MapFoundation-XC', '>= 5.2.1'
end
