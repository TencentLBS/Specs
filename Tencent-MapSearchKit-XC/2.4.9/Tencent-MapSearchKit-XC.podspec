Pod::Spec.new do |s|
    s.name             = 'Tencent-MapSearchKit-XC'
    s.version          = '2.4.9'
    s.summary          = 'Tencent iOS map search SDK'
    s.homepage         = 'https://lbs.qq.com'
    s.license          = { :type => 'MIT' }
    s.author           = { 'TencentLBS' => 'tencentlbspod@outlook.com' }
        s.source           = {
      :http => 'https://framework-70105.njc.vod.tencent-cloud.com/mapSearch/result/QMapSearchKit_xc_2.4.9-1796556836.zip',
      :sha256 => '57b1ca364159c57c1e1247c6a6e476388cfa5fb39b458f557d6c6e8e5f90d22e'
    }

    s.ios.deployment_target = '12.0'

    s.vendored_frameworks = 'QMapSearchKit.xcframework'

    s.libraries = [ 'z', 'c++' ]
    s.frameworks = 'UIKit', 'Foundation', 'CoreLocation', 'Security'
    s.pod_target_xcconfig = { 'OTHER_LDFLAGS' => '-lObjC' }

    # 对外版：依赖 QMapFoundationKit（QMapNetworkManager / QFoundationPrivacy）
    # 与 Tencent-MapSDK-XC / Tencent-MapSDK-FULL-XC 依赖同一 Foundation pod，共存时由 CocoaPods 合并为一份
    s.dependency 'Tencent-MapFoundation-XC', '>= 5.2.4'
end
