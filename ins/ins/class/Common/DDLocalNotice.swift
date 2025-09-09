//
//  DDLocalNotice.swift
//  ins
//
//  Created by 陶博 on 2025/9/2.
//

import Foundation
import RxSwift
import RxCocoa

/// 本地通知
@objc class DDLocalNotice: NSObject {
    
    let disposeBag = DisposeBag()
    
    @objc static let shared = DDLocalNotice()
    private override init() {}
    
    @objc func addObserver() {
        // 登录成功
        NotificationCenter.default.rx.notification(NSNotification.Name(kInsLoginSuccess))
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] _ in
                guard let self = self else { return }
                setLocalNoticeFor14Days(enumType: DDLoginNoticeType.self)
            })
            .disposed(by: disposeBag)
        
        // 退出登录
        NotificationCenter.default.rx.notification(NSNotification.Name(kInsLogout))
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] _ in
                guard let self = self else { return }
                setLocalNoticeFor14Days(enumType: DDLogoutNoticeType.self)
            })
            .disposed(by: disposeBag)
    }
    
    // 用于设置每天 17:00 发送通知，重复 14 天
    func setLocalNoticeFor14Days(enumType: any DDLocalNoticeAble.Type) {
        cancelAllLocalNotices()// 先取消所有推送
        let content = UNMutableNotificationContent()
        content.sound = .default
        content.userInfo = ["flag": "login/logout"]

        let calendar = Calendar.current
        let timeZone = TimeZone.current // 获取用户当前时区
        // 获取今天的 17:00 或下一天的 17:00（如果已过今天 17:00）
        let now = Date()
        var baseDateComponents = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: now)
        if enumType is DDLogoutNoticeType.Type {
            // 未登录
            baseDateComponents.hour = 17
            baseDateComponents.minute = 0
            baseDateComponents.second = 0
        } else {
            // 已登录
            baseDateComponents.hour = 18
            baseDateComponents.minute = 30
            baseDateComponents.second = 0
        }
        baseDateComponents.timeZone = timeZone // 设置时区为用户当前时区

        guard let baseDate = calendar.date(from: baseDateComponents) else { return }
        let startDate = baseDate > now ? baseDate : calendar.date(byAdding: .day, value: 1, to: baseDate)!

        for dayOffset in 0..<14 {
            guard let triggerDate = calendar.date(byAdding: .day, value: dayOffset, to: startDate) else { continue }

            let type = enumType.allCases.randomElement() as! (any DDLocalNoticeAble)
            content.title = type.title
            content.body = type.content
            
            let components = calendar.dateComponents([.year, .month, .day, .hour, .minute, .second], from: triggerDate)
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)

            let identifier = "login_notice_\(UUID().uuidString)"
            let request = UNNotificationRequest(identifier: identifier,
                                                content: content,
                                                trigger: trigger)
            UNUserNotificationCenter.current().add(request) { error in
                if let error = error {
                    debugPrint("Notification scheduling error: \(error.localizedDescription)")
                }
            }
        }
    }
    
    /// 取消所有通知
    func cancelAllLocalNotices() {
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()
        center.removeAllDeliveredNotifications()
    }
    
}

protocol DDLocalNoticeAble: CaseIterable {
    var title: String { get }
    var content: String { get }
}

/// 未登录的通知详情
enum DDLogoutNoticeType: DDLocalNoticeAble {
    case one, two, three, four
    
    var title: String {
        switch self {
        case .one:
            "Someone’s been watching you 👀"
        case .two:
            "Your followers are slipping away… 💔"
        case .three:
            "Your daily IG stats are ready! 📊"
        case .four:
            "Something happened on your IG…⚡"
        }
    }
    
    var content: String {
        switch self {
        case .one:
            "Curious who’s been stalking your IG profile? Tap to log in and unlock the full list before it disappears."
        case .two:
            "You may have lost followers without even noticing. Don’t wait—log in to check the details before more disappear."
        case .three:
            "Your new insights have been generated, including followers gained, lost, and hidden visitors. Log in today to see everything in detail."
        case .four:
            "New followers, lost fans, and secret profile views—big changes are happening on your Instagram right now. Tap to log in to catch up instantly and stay ahead."
        }
    }
}


/// 已登录的通知内容
enum DDLoginNoticeType: DDLocalNoticeAble {
    case one, two, three
    
    var title: String {
        switch self {
        case .one:
            "You have some new visitors today  👀"
        case .two:
            "Oops… Someone just dropped you 😢"
        case .three:
            "You've got some new followers today 🎉"
        }
    }
    
    var content: String {
        switch self {
        case .one:
            "Your profile just got xx visits today, including people who don’t even follow you. Tap to see who they are before the list disappears."
        case .two:
            "Tap to see who unfollowed you today, and spot the changes in your circle immediately."
        case .three:
            "Curious who they are? Tap to discover your latest admirers and welcome them now."
        }
    }
}
