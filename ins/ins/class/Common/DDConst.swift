//
//  DDConst.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation


/// 是否是第一次启动
let firstInstall = "UserDefaultfirstInstall"

/// 是否是生产环境
let isRelese = Bundle.main.bundleIdentifier?.contains("com.seamobitech.repost") ?? false

/// 内购id
var weekly2_99 = isRelese ? "" : "weekly2.99"

/// ins是否登录的key
let kUserInsLogin = "USER_INS_login"

/// ins登录成功的通知
let kInsLoginSuccess = "Ins_Login_Success"

/// ins退出登录的通知
let kInsLogout = "Ins_Logout"

/// 用户内购成功
let kUserIapSuccess = "USER_IAP_Success"


