//
//  ArmchairTool.swift
//  ins
//
//  Created by 陶博 on 2025/8/18.
//

import Foundation
import Armchair

@objc class ArmchairTool: NSObject {
    @objc static let shared = ArmchairTool()
    
    @objc func configArmchair() {
        Armchair.appID("6462401460")
        // 决定了用户需要将您的应用程序的相同版本安装多少天才会收到评分提示。它的默认值是 30 天。
        Armchair.daysUntilPrompt(0)
        // 决定了用户需要使用相同版本的您的 App 多少次才会被提示进行评分。其默认值为 20 次使用。
        Armchair.usesUntilPrompt(0)
        // 决定了当用户在第一次收到提醒时选择"稍后提醒我"选项后，Armchair 将等待多少天再次提醒用户评分。默认值为 1 天。值为 0 将移除"稍后提醒我"按钮并禁用此功能。
        Armchair.daysBeforeReminding(1)
        // 设置重要事件的阈值，应用中使用重要事件来跟踪用户执行重要操作时调用【Armchair.userDidSignificantEvent(true)】
//        Armchair.significantEventsUntilPrompt(5)
        // 每次启动重置重要事件的次数为0
//        Armchair.resetSignificantEventCount()
        // 用系统的评分
        Armchair.useStoreKitReviewPrompt(true)
        Armchair.debugEnabled(false)
    }
    
    /// 展示评分窗口
    @objc func showArmchair() {
        Armchair.showPrompt()
    }
}
