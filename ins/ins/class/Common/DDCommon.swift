//
//  DDCommon.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation

/// OB类型枚举
@objc enum ThemeType: Int {
    case def, one
}

@objc class DDCommon: NSObject {
    
    @objc static let shared = DDCommon()
    
    /// OB的类型
    var themeType: ThemeType = .def
    
    /// 是否是OB启动
    var isOBLaunch = false
    
    /// 是否是热启动
    @objc var isHotLaunch = false
    
    /// 是否正在显示插屏广告
    var isInterstitialShowing = false
    
    /// 项目的TabBarController
    @objc var ddTabBarController: CYLTabBarController = CYLTabBarController()
    
    /// 设置TabBarController的显隐
    /// - Parameter isHidden: 是否隐藏
    func setTabbarHidden(_ isHidden: Bool) {
        if #available(iOS 18.0, *) {
            DDCommon.shared.ddTabBarController.setTabBarHidden(isHidden, animated: true)
        } else {
            DDCommon.shared.ddTabBarController.tabBar.isHidden = isHidden
        }
    }
    
    /// 退出登录
    func logout() {
        // 删除数据库
        RealmDB.shared.deleteDB()
//#if DEBUG
//#else
        // 清除Cookies
        // 1. 清除 HTTPCookieStorage 中的 Cookies
        HTTPCookieStorage.shared.removeCookies(since: Date.distantPast)
        
        // 2. 清除 WebView 存储的数据（包括 Cookies、缓存等）
        WKWebsiteDataStore.default().fetchDataRecords(ofTypes: WKWebsiteDataStore.allWebsiteDataTypes()) { records in
            WKWebsiteDataStore.default().removeData(ofTypes: WKWebsiteDataStore.allWebsiteDataTypes(),
                                                    for: records,
                                                    completionHandler: {
                print("Web data and cookies cleared")
            })
        }
//#endif
        
        
        // 设置本地登录数据为false
        UserDefaults.standard.set(false, forKey: kUserInsLogin)
        // 发送退出登录的通知
        NotificationCenter.default.post(name: NSNotification.Name(kInsLogout), object: nil)
    }
    
}

