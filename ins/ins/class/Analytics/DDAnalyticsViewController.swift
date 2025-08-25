//
//  DDAnalyticsViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import UIKit
import SwiftUI
import RealmSwift

class DDAnalyticsViewController: DDViewController, SwiftUIable {
    
    var vm = DDAnalyticsViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        vm.getAnalyticsData()
        
//        let isLogin: Bool = DDUserDefaults.getValue(forKey: "USER_INS_login") as? Bool ?? false
//        if isLogin == false {
//            DDRoute.shared.toLogin { [weak self] in
//                self?.getUserInfoData()
//            }
//        } else {
//            getUserInfoData()
//        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func commonInit() {
        let swiftUIView = DDAnalyticsView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    
    
    override func goIapVC() {
        vm.login()
    }

}

// MARK: Stories的ViewModel
class DDAnalyticsViewModel: ObservableObject {
    
    /// 用户信息
    @Published var userInfo = DDUserInfo()
    
    /// Analytics的数据arr
    @Published var analyticsArr = [AnalyticsListModel]()
    
    /// 正在加载
    @Published var isLoading = false
    
    /// 获取用户信息
    func getAnalyticsData() {
        DDInsDataTool.shared.getAnalyticsData { [weak self] userInfo in
            guard let self = self else { return }
            DDCommon.shared.userInfo = userInfo // 保存数据
            self.userInfo = userInfo
            self.setAnalyticsArr(userInfo)
        }
    }
    
    /// 设置底部的变化数据
    func setAnalyticsArr(_ userInfo: DDUserInfo) {
        self.analyticsArr = AnalyticsListType.allCases.map { type in
            var model = AnalyticsListModel(analyticsType: type)
            switch type {
            case .dailyNewFollowers:
                // 新增粉丝
                model.curValue = userInfo.getNewFollowers().count
                model.changeValue = userInfo.getNewFollowers().count
            case .dailyLostFollowers:
                // 取关的粉丝
                model.curValue = userInfo.getLostFollowers().count
                model.changeValue = userInfo.getLostFollowers().count
            case .dailyProfileVisitors:
                // 主页访问量
                break
            case .dontFollowMeBack:
                // 当前账号关注、但未关注当前账号的用户
                model.curValue = userInfo.getDontFollowMeBack().count
                model.changeValue = userInfo.getDontFollowMeBackChange()
            case .iDontFollowBack:
                // 关注当前账号、但当前账号未关注的用户
                model.curValue = userInfo.getIdontFollowBack().count
                model.changeValue = userInfo.getIdontFollowBackChange()
            case .whoBlockedMe:
                break
            case .blockedByMe:
                // 当前账号屏蔽的用户
                model.curValue = userInfo.blockedArr.count
                model.changeValue = userInfo.getBlockedByMeChange()
            case .secretAdmirers:
                // 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人
                model.curValue = userInfo.getSecretAdmirers().count
                model.changeValue = userInfo.getSecretAdmirersChange()
            case .mutualFollowing:
                // 当前账号关注的用户中、也关注了当前账号的用户
                model.curValue = userInfo.getMutualFollowing().count
                model.changeValue = userInfo.getMutualFollowingChange()
            case .deletedCommentsLikes:
                // 在拉到的帖子中，原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
                model.curValue = userInfo.deletedCommentsLikesList.count
                model.changeValue = userInfo.getDeletedCommentsLikesChangeValue()
            }
            return model
        }
    }
    
    /// 更新Analytics
    func updateAnalytics() {
        
    }
    
    /// 退出登录
    func logout() {
        
    }
    
    func login() {
        DDRoute.shared.toLogin()
    }
    
}

/// Analytics的model
struct AnalyticsListModel: Identifiable {
    var id = UUID()
    
    /// 数据类型
    var analyticsType: AnalyticsListType = .dailyNewFollowers
    
    /// 当前的数据
    var curValue = 0
    
    /// 改变的数据
    var changeValue = 0
    
}


enum AnalyticsListType: CaseIterable {
    /// 显示今日新增的关注者
    case dailyNewFollowers,
         /// 显示今日对比上一个自然日取关的用户
         dailyLostFollowers,
         /// 显示今日访问主页的用户。如果今日无访问就显示0
         dailyProfileVisitors,
         /// 显示所有当前账号关注、但未关注当前账号的用户
         dontFollowMeBack,
         /// 显示所有关注当前账号、但当前账号未关注的用户
         iDontFollowBack,
         /// 显示所有屏蔽当前账号的用户
         whoBlockedMe,
         /// 显示当前账号屏蔽的用户
         blockedByMe,
         /// 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人，具体计算逻辑
         secretAdmirers,
         /// 显示当前账号关注的用户中、也关注了当前账号的用户
         mutualFollowing,
         /// 在拉到的帖子中，原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
         deletedCommentsLikes
    
    var titleString: String {
        switch self {
        case .dailyNewFollowers:
            "Daily New Followers"
        case .dailyLostFollowers:
            "Daily Lost Followers"
        case .dailyProfileVisitors:
            "Daily Profile Visitors"
        case .dontFollowMeBack:
            "Don't Follow Me Back"
        case .iDontFollowBack:
            "I Don't Follow Back"
        case .whoBlockedMe:
            "Who Blocked Me"
        case .blockedByMe:
            "Blocked By Me"
        case .secretAdmirers:
            "Secret Admirers"
        case .mutualFollowing:
            "Mutual Following"
        case .deletedCommentsLikes:
            "Deleted Comments & Likes"
        }
    }
    
    var imageName: String {
        switch self {
        case .dailyNewFollowers:
            "analytics_main_logo0"
        case .dailyLostFollowers:
            "analytics_main_logo1"
        case .dailyProfileVisitors:
            "analytics_main_logo2"
        case .dontFollowMeBack:
            "analytics_main_logo3"
        case .iDontFollowBack:
            "analytics_main_logo4"
        case .whoBlockedMe:
            "analytics_main_logo5"
        case .blockedByMe:
            "analytics_main_logo6"
        case .secretAdmirers:
            "analytics_main_logo7"
        case .mutualFollowing:
            "analytics_main_logo8"
        case .deletedCommentsLikes:
            "analytics_main_logo9"
        }
    }
    
    
    
}
