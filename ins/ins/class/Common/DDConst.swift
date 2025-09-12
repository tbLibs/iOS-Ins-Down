//
//  DDConst.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation


/// 是否显示OB页
let isNotShowGuide = "isNotShowGuide"

/// 是否是生产环境
let isRelese = Bundle.main.bundleIdentifier?.contains("com.seamobitech.repost") ?? false

/// 周内购id
var weekly4_99 = isRelese ? "weekly_pro_trial" : "month_0_49"

/// 月内购id
var monthly7_99 = isRelese ? "repost_week_one" : "LGTVRemote_yeay_3_99"

/// ins是否登录的key
let kUserInsLogin = "USER_INS_login"

/// ins登录成功的通知
let kInsLoginSuccess = "Ins_Login_Success"

/// ins退出登录的通知
let kInsLogout = "Ins_Logout"

/// ins网络错误的信息
let kInsNetworkError = "kInsNetworkError"

/// 点击了stories的tab
let kClickStoriesTab = "kClickStoriesTab"

/// 用户内购成功
let kUserIapSuccess = "USER_IAP_Success"


