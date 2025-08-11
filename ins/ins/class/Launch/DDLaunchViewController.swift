//
//  DDLaunchViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import UIKit
import FirebaseRemoteConfig
import RxSwift

@objc class DDLaunchViewController: DDViewController {
    
    let disposeBag = DisposeBag()

    var remoteConfig: RemoteConfig!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        remoteConf()
        getFireBaseRemoteConfig()
    }
    
    func commonInit() {
        view.backgroundColor = .color010101
    }
    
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
        DDCommon.shared.themeType = ThemeType(rawValue: self.remoteConfig["OBType"].numberValue.intValue) ?? .def
        debugPrint("获取到的themeType=\(DDCommon.shared.themeType)")
//        DDCommon.shared.themeType = .def
        setRootVC()
    }
    
    
    /// 去引导页
    func setRootVC() {
        // 判断window.rootViewController
        let isShowGuide = DDUserDefaults.getValue(forKey: firstInstall) as? Bool ?? false
        if isShowGuide {
            DDRoute.shared.toGuideVC()
        } else {
            setNormalRootVC()
        }
    }
    
    func setNormalRootVC() {
        let config = DDTabbarControllerConfig()
        config.tabBarController.delegate = self
        KWindow?.rootViewController = config.tabBarController
    }
    
}

extension DDLaunchViewController: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        if tabBarController.selectedIndex == 1 {
            ThinkingAnalyticsSDK.sharedInstance()?.track("click_home_more")
        }
    }
}
