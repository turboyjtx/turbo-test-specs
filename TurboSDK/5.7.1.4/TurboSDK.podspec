TOBID_VERSION = '5.10.3'
Pod::Spec.new do |s|

  s.name         = 'TurboSDK'    # 库名称
  s.version      = '5.7.1.4'    # 新增优推，Ubix广告源，基于Tobid5.6.0
  s.summary      = 'TurboSDK'   # 库的描述信息
  s.homepage     = 'https://markmedia.com.cn/#/'  
  s.license      = 'MIT'   # 固定
  s.authors      = {'lee' => '417151840@qq.com'}  # 作者 => 邮箱
  s.platform     = :ios, '13.0'    # iOS版本最低限制
  s.source       = {:git => 'https://github.com/kookf/TurboTBSDK.git', :tag => s.version.to_s}     # 前部分是库在GitHub上的地址  后边意思是tag与库version一致
  s.source_files = 'TurboSDK.framework/Headers/**/*.{h,m}'  # 路径
  s.vendored_frameworks= 'TurboSDK.framework'
  

  #默认子库
  s.default_subspec = 'All'

  s.subspec 'Core' do |ss|
    ss.vendored_frameworks= 'TurboSDK.framework'
    ss.dependency 'ToBid-iOS-RC', TOBID_VERSION
  end

  ##########official#########
  s.subspec 'GDTAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/GDTAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end

  s.subspec 'KSAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/KSAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'BaiduAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/BaiduAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'GromoreAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/GromoreAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'CSJAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/CSJAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'AdScopeAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/AdScopeAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end

 
  s.subspec 'MSAdAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/MSAdAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'OctopusAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/OctopusAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'PTGAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/PTGAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'JuTuiAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/JuTuiAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'WangMaiAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/WangMaiAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'QuMengAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/QuMengAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'KuyingAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/KuyingAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'LMAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/LingmoAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'BulukenAdapter' do |ss|
    ss.dependency 'ToBid-iOS-RC/BulukenAdapter', TOBID_VERSION
    ss.dependency 'TurboSDK/Core'
  end

  ##########non-official##########

  s.subspec 'ZFAdapter' do |ss|
    ss.dependency 'HZZFAdSDK-ToBid', '1.10.6'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'FSAdapter' do |ss|
    ss.dependency 'FSToBidAdapter', '1.2.0'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'AGAdapter' do |ss|
    ss.dependency 'AdGainSDKTobidRCAdapter', '4.2.7.1'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'AVAdapter' do |ss|
    ss.dependency 'advista-tobid-rc-adapter', '1.0.1'
    ss.dependency 'advista', '1.4.16.1'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'YTAdapter' do |ss|
    ss.dependency 'YouTuiAdSDKTobidAdapter', '0.1.7'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'UBAdapter' do |ss|
    ss.dependency 'UBToBidAdapter', '2.1.0'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'JYAdapter' do |ss|
    ss.dependency 'JYToBidAdapter', '2.1.11'
    ss.dependency 'TurboSDK/Core'
  end


  s.subspec 'HXAdapter' do |ss|
    ss.vendored_frameworks= 'HuanxiaoAdsAwmAdapterSDK.xcframework'
    ss.dependency 'HuanxiaoSDK', '1.6.2'
    ss.dependency 'TurboSDK/Core'
  end

  s.subspec 'Main' do |ss|
    ss.dependency 'TurboSDK/GDTAdapter'
    ss.dependency 'TurboSDK/KSAdapter'
    ss.dependency 'TurboSDK/BaiduAdapter'
    ss.dependency 'TurboSDK/GromoreAdapter'
    ss.dependency 'TurboSDK/CSJAdapter'
    ss.dependency 'TurboSDK/AdScopeAdapter'
    ss.dependency 'TurboSDK/MSAdAdapter'
    ss.dependency 'TurboSDK/OctopusAdapter'
  end

  s.subspec 'gybk' do |ss|#光影边框
    ss.dependency 'TurboSDK/MSAdAdapter'
    ss.dependency 'TurboSDK/OctopusAdapter'
    ss.dependency 'TurboSDK/PTGAdapter'
    ss.dependency 'TurboSDK/JuTuiAdapter'
    ss.dependency 'TurboSDK/WangMaiAdapter'
    ss.dependency 'TurboSDK/QuMengAdapter'
    ss.dependency 'TurboSDK/ZFAdapter'
    ss.dependency 'TurboSDK/FSAdapter'
    ss.dependency 'TurboSDK/AGAdapter'
    ss.dependency 'TurboSDK/AVAdapter'
    ss.dependency 'TurboSDK/YTAdapter'
    ss.dependency 'TurboSDK/UBAdapter'
  end

  s.subspec 'All' do |ss|
    #official
    ss.dependency 'TurboSDK/GDTAdapter'
    ss.dependency 'TurboSDK/KSAdapter'
    ss.dependency 'TurboSDK/BaiduAdapter'
    ss.dependency 'TurboSDK/GromoreAdapter'
    ss.dependency 'TurboSDK/CSJAdapter'
    ss.dependency 'TurboSDK/AdScopeAdapter'
    ss.dependency 'TurboSDK/MSAdAdapter'
    ss.dependency 'TurboSDK/OctopusAdapter'
    ss.dependency 'TurboSDK/PTGAdapter'
    ss.dependency 'TurboSDK/JuTuiAdapter'
    ss.dependency 'TurboSDK/WangMaiAdapter'
    ss.dependency 'TurboSDK/QuMengAdapter'
    ss.dependency 'TurboSDK/KuyingAdapter'
    ss.dependency 'TurboSDK/LMAdapter'
    ss.dependency 'TurboSDK/BulukenAdapter'
    #non-official
    ss.dependency 'TurboSDK/ZFAdapter'
    ss.dependency 'TurboSDK/FSAdapter'
    ss.dependency 'TurboSDK/AGAdapter'
    ss.dependency 'TurboSDK/AVAdapter'
    ss.dependency 'TurboSDK/YTAdapter'
    ss.dependency 'TurboSDK/UBAdapter'
    ss.dependency 'TurboSDK/JYAdapter'
    ss.dependency 'TurboSDK/HXAdapter'
  end


  s.frameworks   = 'UIKit', 'Foundation' # 依赖框架
  s.requires_arc = true   # arc
  s.pod_target_xcconfig = { 'VALID_ARCHS' => 'x86_64 armv7 arm64' }



end
