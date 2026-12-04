Pod::Spec.new do |s|
    s.name             = 'Tencent-MapSDK-FULL'
    s.version          = '6.17.0'
    s.summary          = 'Tencent iOS map SDK'
    s.homepage         = 'https://lbs.qq.com/mobile/iOSMapSDK/mapGuide/summary'
    s.license          = { :type => 'MIT' }
    s.author           = { 'TencentLBS' => 'tencentlbspod@outlook.com' }
        s.source           = {
      :http => 'https://framework-70105.njc.vod.tencent-cloud.com/map/result/QMapKitNavi_6.17.0-1796391840.zip',
      :sha256 => 'a3679a144773cb8782453142387d9986f2c1a0446e0bff49b3dc0e39f18f4786'
    }

    s.ios.deployment_target = '12.0'

    s.vendored_frameworks = "QMapKit.framework"
    s.resource = "QMapKit.framework/QMapKit.bundle"
    
  
    s.libraries = [ 'z', 'c++', 'sqlite3.0' ]
    s.frameworks = 'UIKit', 'Foundation'
    s.user_target_xcconfig = {
      'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64',
      'OTHER_LDFLAGS[sdk=iphoneos*]' => '$(inherited) -weak_framework "MetalFX"'
    }
    s.pod_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
    s.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '-lObjC' }

    s.dependency 'Tencent-MapFoundation', '>= 5.2.4'
end
