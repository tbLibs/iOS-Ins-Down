//
//  ADConst.swift
//  ins
//
//  Created by 陶博 on 2025/9/23.
//

import Foundation

/// 开屏广告的id
let openScreenid = isRelese ? "" : "ca-app-pub-3940256099942544/5575463023"

/// banner广告的id
let bannerid = isRelese ? "" : "ca-app-pub-3940256099942544/2435281174"

/// OB流程关闭订阅页、冷启动插页广告的id
let openScreenInterstitialid = isRelese ? "" : "ca-app-pub-3940256099942544/4411468910"

/// 切换主导航栏tab插页（1次/分钟展示限制）广告的id
let switchTabInterstitialid = isRelese ? "" : "ca-app-pub-3940256099942544/4411468910"

/// 登录账号/刷新成功插页
/// 用户列表页返回按钮插页
/// Repost详情页返回按钮插页
/// Post & Stories详情页返回按钮插页
let tapBackInterstitialid = isRelese ? "" : "ca-app-pub-3940256099942544/4411468910"


