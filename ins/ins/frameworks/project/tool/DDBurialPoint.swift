//
//  DDBurialPoint.swift
//  ins
//
//  Created by 陶博 on 2025/9/10.
//

import Foundation
import FirebaseCore
import FirebaseAnalytics
import ThinkingSDK


@objc class DDBurialPoint: NSObject {
    @objc static let shared = DDBurialPoint()
    private override init() {}
    
    /// 埋点
    /// - Parameter type: 类型
    @objc func burialPoint(_ key: String, parameters: [String: Any]? = nil) {
        TDAnalytics.track(key, properties: parameters)
        Analytics.logEvent(key, parameters: parameters)
        EventLogger.sharedInstance().logEvent(key, andParam: parameters ?? [:])
    }
    
    /// 上传页面埋点
    /// - Parameter name: 页面名称
    @objc func pageName(_ name: String) {
        burialPoint("insios_page_expose", parameters: ["page_name": name])
    }
    
    /// 核心事件
    /// - Parameter name: 事件名称
    @objc func coreAction(_ name: String) {
        burialPoint("insios_core_action", parameters: ["action": name])
    }
    
}
