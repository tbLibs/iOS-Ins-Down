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
    
    static let shared = DDCommon()
    
    /// OB的类型
    var themeType: ThemeType = .def
    
    /// 保存的用户信息
    var userInfo: DDUserInfo = DDUserInfo()
    
    /// 项目的TabBarController
    var ddTabBarController: CYLTabBarController = CYLTabBarController()
    
    /// 设置TabBarController的显隐
    /// - Parameter isHidden: 是否隐藏
    func setTabbarHidden(_ isHidden: Bool) {
        if #available(iOS 18.0, *) {
            DDCommon.shared.ddTabBarController.setTabBarHidden(isHidden, animated: true)
        } else {
            DDCommon.shared.ddTabBarController.tabBar.isHidden = true
        }
    }
    
}

