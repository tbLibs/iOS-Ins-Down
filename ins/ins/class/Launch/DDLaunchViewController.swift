//
//  DDLaunchViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import UIKit
import FirebaseRemoteConfig
import RxSwift
import GoogleMobileAds

@objc class DDLaunchViewController: DDViewController {
    
    let disposeBag = DisposeBag()

    var remoteConfig: RemoteConfig!
    
    /// Number of seconds remaining to show the app open ad.
    /// This simulates the time needed to load the app.
    var secondsRemaining: Int = 5
    /// The countdown timer.
    var countdownTimer: Timer?
    /// Indicates whether the Google Mobile Ads SDK has been intitialized.
    private var isMobileAdsStartCalled = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        remoteConf()
        getFireBaseRemoteConfig()
        AppOpenAdManager.shared.showAdIfAvailable()
    }
    
    func commonInit() {
        view.backgroundColor = .color010101
    }
}

// MARK: firebase的远程配置
extension DDLaunchViewController {
    func remoteConf() {
        remoteConfig = RemoteConfig.remoteConfig()
        remoteConfig.setDefaults(fromPlist: "remote_config_defaults")
        let settings = RemoteConfigSettings()
        settings.minimumFetchInterval = 0
        settings.fetchTimeout = 8.0 // 超时时间8秒
        remoteConfig.configSettings = settings
    }
    
    
    /// 获取远程配置
    func getFireBaseRemoteConfig() {
        Observable<Void>.create { observer in
            self.remoteConfig.fetchAndActivate { _, error in
                debugPrint("获取fetchAndActivate")
                if let error = error {
                    observer.onError(error)
                } else {
                    observer.onNext(())
                    observer.onCompleted()
                }
            }
            return Disposables.create()
        }
        .timeout(.seconds(2), scheduler: MainScheduler.instance)
        .retry(3) // 重试3次
        .observe(on: MainScheduler.instance)
        .subscribe(onNext: { [weak self] in
            guard let self = self else { return }
            debugPrint("fetchAndActivate 拉取成功")
            getThemeTypeFormRemoteConfig()
        }, onError: { [weak self] error in
            guard let self = self else { return }
            debugPrint("fetchAndActivate 最终失败: \(error.localizedDescription)")
            getThemeTypeFormRemoteConfig()
        })
        .disposed(by: disposeBag)
    }
    
    /// 从远程配置中获取主题类型
    func getThemeTypeFormRemoteConfig() {
        // 主题
        DDCommon.shared.themeType = ThemeType(rawValue: self.remoteConfig["insiOS_OBType"].numberValue.intValue) ?? .def
        debugPrint("获取到的themeType=\(DDCommon.shared.themeType)")
        
#if DEBUG
        DDCommon.shared.themeType = .one
#else
        
#endif
//        DDCommon.shared.themeType = .one
        DDRoute.shared.setRootVC()
    }
}

// MARK: admob的开屏广告
extension DDLaunchViewController {
    
    
}

