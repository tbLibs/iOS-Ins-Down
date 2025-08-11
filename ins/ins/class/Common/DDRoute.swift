//
//  DDRoute.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation

class DDRoute: NSObject {
    static let shared = DDRoute()
    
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
}
