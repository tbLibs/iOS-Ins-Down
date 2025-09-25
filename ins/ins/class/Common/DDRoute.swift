//
//  DDRoute.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation
import TBBasicLib
import RxSwift
import RxCocoa

@objc class DDRoute: NSObject {
    
    @objc static let shared = DDRoute()
    
    private let disposeBag = DisposeBag()
    
    /// 给tab的插屏广告做限制（最多1分钟一次）
    private let interstitialTapSubject = PublishSubject<Void>()
    
    override init() {
        super.init()
        // 在初始化中订阅、限制频率
        interstitialTapSubject
            // throttle: 最多每 一分钟 才允许一次触发
            .throttle(.seconds(60), scheduler: MainScheduler.instance)
            .subscribe(onNext: {
                // 真正调用展示
                DDSwitchTabInterstitialManager.shared.showAd()
            })
            .disposed(by: disposeBag)
    }
    
    /// 跳转OB页面
    func toGuideVC() {
        
        switch DDCommon.shared.themeType {
        case .def:
            let nav = DDNavigationController(rootViewController: InsGuideIntroVC())
            KWindow?.rootViewController = nav
        case .one:
            let nav = DDNavigationController(rootViewController: DDOB1ViewController())
            KWindow?.rootViewController = nav
        default:
            break
        }
    }
    
    /// 跳转主页面
    func setNormalRootVC() {
        let config = DDTabbarControllerConfig()
        config.tabBarController.delegate = self
        DDCommon.shared.ddTabBarController = config.tabBarController
#if DEBUG
//        DDCommon.shared.ddTabBarController.selectedIndex = 1
#endif
        KWindow?.rootViewController = config.tabBarController
    }
    
    /// 去引导页
    func setRootVC() {
        // 判断window.rootViewController
        let isNotShowGuide = DDUserDefaults.getValue(forKey: isNotShowGuide) as? Bool ?? false
#if DEBUG
        if isNotShowGuide {
            setNormalRootVC()
        } else {
            DDRoute.shared.toGuideVC()
        }
#else
        if isNotShowGuide {
            setNormalRootVC()
        } else {
            DDRoute.shared.toGuideVC()
        }
#endif
        
    }
    
    /// 跳转登录引导页面
    func toLoginGuide(_ isShowLogin: Bool = true) {
        let vc = DDLoginGuideViewController()
        vc.isShowLogin = isShowLogin
        let nav = DDNavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .fullScreen
        UIViewController.getCurrentViewController()?.present(nav, animated: true)
    }
    
    /// 跳转登录页面
    func toLogin(_ callBack: (()->Void)? = nil) {
        // 删除数据库&清空Cookies
        DDCommon.shared.logout()
        let vc = DDWebViewInsLoginViewController()
        vc.callBack = {
            callBack?()
        }
        let nav = DDNavigationController(rootViewController: vc)
        nav.modalPresentationStyle = .fullScreen
        UIViewController.getCurrentViewController()?.present(nav, animated: true)
    }
    
    /// 跳转到指定username的Instagram主页
    /// - Parameter username: username
    func toInstagramFor(username: String) {
        if let url = URL(string: "instagram://user?username=\(username)") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            } else {
                // App 未安装，跳转网页版
                if let webURL = URL(string: "https://www.instagram.com/instagram/") {
                    UIApplication.shared.open(webURL)
                }
            }
        }
    }
    
    /// 跳转到指定帖子的页面
    /// - Parameter username: username
    func toInstagramPostFor(mediaId: String) {
        if let url = URL(string: "instagram://media?id=\(mediaId)") {
            if UIApplication.shared.canOpenURL(url) {
                UIApplication.shared.open(url)
            } else {
                // App 未安装，跳转网页版
                if let webURL = URL(string: "https://www.instagram.com/instagram/") {
                    UIApplication.shared.open(webURL)
                }
            }
        }
    }
    
}


extension DDRoute: UITabBarControllerDelegate {
    func tabBarController(_ tabBarController: UITabBarController, didSelect viewController: UIViewController) {
        if !DDVipTool.isVip {
            // 切换tab展示广告，不直接调用 showLoadInterstitial，而是发信号
            interstitialTapSubject.onNext(())
        }
    }
    
//    func tabBarController(_ tabBarController: UITabBarController, shouldSelect viewController: UIViewController) -> Bool {
//        if viewController == tabBarController.viewControllers?[1] {
//            let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
//            if isLogin == false {
//                DDCommon.shared.ddTabBarController.selectedIndex = 0
//                NotificationCenter.default.post(name: NSNotification.Name(kClickStoriesTab), object: nil)
//            }
//            return isLogin
//        }
//        return true
//    }
    
}

