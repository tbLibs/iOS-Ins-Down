//
//  DDLaunchViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import UIKit
import FirebaseRemoteConfig
import RxSwift
import RxCocoa
import GoogleMobileAds

@objc class DDLaunchViewController: DDViewController {
    
    let disposeBag = DisposeBag()

    var remoteConfig: RemoteConfig!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        remoteConf()
        adConfig()
        zipObservable()
    }
    
    /// 组合监听
    func zipObservable() {
        
        // 组合、超时 8 秒
        Observable.zip(self.remoteConfigObs(), self.adLoadObs())
            .timeout(.seconds(8), scheduler: MainScheduler.instance)
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] (_, _) in
                guard let self = self else { return }
                // 两者都成功
                debugPrint("两者都成功")
                getThemeTypeFormRemoteConfig()
            }, onError: { [weak self] error in
                guard let self = self else { return }
                // 超时或任意 一个 出错
                debugPrint("超时或任意 一个 出错")
                getThemeTypeFormRemoteConfig()
            })
            .disposed(by: disposeBag)
        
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
    
    /// 加载远程配置
    /// - Returns: 订阅
    func remoteConfigObs() -> Observable<Void> {
        return Observable<Void>.create { observer in
            self.remoteConfig.fetchAndActivate { _, error in
                debugPrint("获取fetchAndActivate")
                if let error = error {
                    debugPrint("获取fetchAndActivate出错")
                    observer.onError(error)
                } else {
                    debugPrint("获取fetchAndActivate成功")
                    observer.onNext(())
                    observer.onCompleted()
                }
            }
            return Disposables.create()
        }
        .timeout(.seconds(2), scheduler: MainScheduler.instance)
        .retry(3)
        .observe(on: MainScheduler.instance)
    }
    
    
    /// 从远程配置中获取主题类型
    func getThemeTypeFormRemoteConfig() {
        // 主题
        DDCommon.shared.themeType = ThemeType(rawValue: self.remoteConfig["insiOS_OBType"].numberValue.intValue) ?? .def
        debugPrint("获取到的themeType=\(DDCommon.shared.themeType)")
        
#if DEBUG
        DDCommon.shared.themeType = .def
#endif
        DDRoute.shared.setRootVC()
    }
}

// MARK: admob的广告
extension DDLaunchViewController {
    
    /// 加载广告
    func adConfig() {
        if !DDVipTool.isVip {
            AppOpenAdManager.shared.showAdIfAvailable() // 开屏广告（热启动）
            DDOpenScreenInterstitialManager.shared.loadAd() // 插页广告
            DDSwitchTabInterstitialManager.shared.loadAd() // 插页广告
            DDTapBackInterstitialManager.shared.loadAd() // 插页广告
        }
    }
    
    /// 开屏广告（热启动）加载成功的监听
    func adLoadObs() -> Observable<Void> {
        
        return Observable<Void>.create { observer in
            if DDVipTool.isVip {
                observer.onNext(())
                observer.onCompleted()
                return Disposables.create()
            } else {
                DDOpenScreenInterstitialManager.shared.loadSuccess = {
                    debugPrint("获取adLoad成功")
                    observer.onNext(())
                    observer.onCompleted()
                }
                return Disposables.create()
            }
        }
    }
    
}

