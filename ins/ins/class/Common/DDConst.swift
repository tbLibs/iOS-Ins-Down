//
//  DDConst.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation

let KWidth = UIScreen.main.bounds.width
let KHeight = UIScreen.main.bounds.height

/// 获取 window
let KWindow = UIApplication.shared
    .connectedScenes
    .compactMap { $0 as? UIWindowScene }
    .flatMap { $0.windows }
    .first { $0.isKeyWindow }

/// 获取状态栏高度
let KStatusBarHeight = (UIApplication.shared
    .connectedScenes
    .compactMap { $0 as? UIWindowScene }
    .first?
    .statusBarManager?.statusBarFrame.height) ?? 0

/// 获取底部安全距离
let KBottomHeight = (UIApplication.shared
    .connectedScenes
    .compactMap { $0 as? UIWindowScene }
    .flatMap { $0.windows }
    .first { $0.isKeyWindow }?
    .safeAreaInsets.bottom) ?? 0

/// 是否是生产环境（根据BundleID判断）
//let isDebug = !Bundle.main.isAppStore


/// 是否是第一次启动
let firstInstall = "UserDefaultfirstInstall"

/// 是否是生产环境
let isRelese = Bundle.main.bundleIdentifier?.contains("com.seamobitech.repost") ?? false

/// 内购id
var weekly2_99 = isRelese ? "" : "weekly2.99"

