Pod::Spec.new do |s|
    s.name             = 'Tencent-MapSDK-XC'
    s.version          = '6.17.0'
    s.summary          = 'Tencent iOS map SDK'
    s.homepage         = 'https://lbs.qq.com/mobile/iOSMapSDK/mapGuide/summary'
    s.license          = { :type => 'MIT' }
    s.author           = { 'TencentLBS' => 'tencentlbspod@outlook.com'  }
        s.source           = {
      :http => 'https://framework-70105.njc.vod.tencent-cloud.com/map/result/QMapKit_xc_6.17.0-1796391840.zip',
      :sha256 => '09b7723b5923d5104245cbf057b1821e05af4b7f1af6001c30387025b30b053c'
    }

    s.ios.deployment_target = '12.0'

   s.vendored_frameworks = "QMapKit.xcframework"
   s.resource = "QMapKit.xcframework/ios-arm64/QMapKit.framework/QMapKit.bundle"
    
  
    s.libraries = [ 'z', 'c++', 'sqlite3.0' ]
    s.frameworks = 'UIKit', 'Foundation'
    s.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '-lObjC' }

    s.dependency 'Tencent-MapFoundation-XC', '>= 5.2.4'
end
