//
//  DDAnalyticsViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import UIKit
import SwiftUI
import RealmSwift
import RxSwift
import ThinkingSDK
import Toast
import TBBasicLib

class DDAnalyticsViewController: DDViewController, SwiftUIable {
    let disposeBag = DisposeBag()
    
    var vm = DDAnalyticsViewModel()
    
    let loginVC = DDWebViewInsLoginViewController()
    let navView = UIView()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        addObservable()
        // 冷启动显示插页广告
        DispatchQueue.main.asyncAfter(deadline: .now()+0.75) {
            DDOpenScreenInterstitialManager.shared.showAd()
            DDOpenScreenInterstitialManager.shared.adDismiss = {
                if DDCommon.shared.isOBLaunch == false {
                    // 显示订阅页
                    DDTool.pushIAPViewController()
                }
            }
        }
        
        let addLocalNot = UserDefaults.standard.bool(forKey: "addLocalNot")
        if addLocalNot == false {
            DDLocalNotice.shared.setLocalNoticeFor14Days(enumType: DDLogoutNoticeType.self) //本地通知
        } else {
            UserDefaults.standard.set(true, forKey: "addLocalNot")
            UserDefaults.standard.synchronize()
        }
        // 添加埋点
        if !isRelese {
            FloatingButtonManager.shared().showFloatingButton()
        }
        // 复制数数的设备id
        if !isRelese {
            UIPasteboard.general.string = TDAnalytics.getDeviceId()
            DispatchQueue.main.async {
                self.view.makeToast("复制成功,设备ID====\(TDAnalytics.getDeviceId())")
            }
        }
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func commonInit() {
        
        let swiftUIView = DDAnalyticsView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
        
        let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
        if isLogin == false {
            addLoginView()
        }
        
        if isLogin == false {
            // 没有登录  跳登录引导页
            DispatchQueue.main.asyncAfter(wallDeadline: .now() + 0.1) {
                DDRoute.shared.toLoginGuide(false)
            }
            DDBurialPoint.shared.pageName("insios_analytics_unlogged")
        } else if !DDVipTool.isVip {
            vm.burialPointType = .coldStart
            // 获取数据
            vm.getAnalyticsData()
            debugPrint("刷新数据-commonInit，！DDVipTool.isVip")
            DDBurialPoint.shared.pageName("insios_analytics_logged")
        } else {
            vm.burialPointType = .coldStart
            // 获取数据
            vm.getAnalyticsData()
            debugPrint("刷新数据-commonInit，DDVipTool.isVip")
            DDBurialPoint.shared.pageName("insios_analytics_logged")
        }
        
    }
    
    /// 添加登录的view
    func addLoginView() {
        // 没有登录  把ins登录页嵌在首页的最上层  登录后隐藏登录的view
        self.view.addSubview(navView)
        navView.backgroundColor = .black
        navView.frame = CGRect(x: 0, y: 0, width: KWidth, height: KStatusBarHeight + 44)
        
        let navTitleLB = UILabel(frame: CGRect(x: 0, y: 44, width: KWidth, height: 44))
        navTitleLB.text = "Login with Instagram".local()
        navTitleLB.textColor = .white
        navTitleLB.font = .boldSystemFont(ofSize: 18)
        navTitleLB.textAlignment = .center
        navView.addSubview(navTitleLB)
        
        let btn = UIButton(type: .custom)
        btn.setImage(UIImage(systemName: "arrow.clockwise"), for: .normal)
        btn.tintColor = .white
        btn.addTarget(self, action: #selector(reloadWebView), for: .touchUpInside)
        navView.addSubview(btn)
        btn.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(8.zoom())
            make.bottom.equalToSuperview()
            make.width.equalTo(50.zoom())
            make.height.equalTo(44)
        }
        
        loginVC.view.frame = CGRect(x: 0, y: KStatusBarHeight + 44, width: KWidth, height: KHeight-(KStatusBarHeight)-44-49-(KBottomHeight))
        self.view.addSubview(loginVC.view)
        self.addChild(loginVC)
    }
    
    @objc func reloadWebView() {
        loginVC.reload()
    }
    
    /// 移除登录的view
    func removeLoginView() {
        if navView.superview != nil {
            navView.removeFromSuperview()
            loginVC.willMove(toParent: nil)
            loginVC.view.removeFromSuperview()
            loginVC.removeFromParent()
        }
    }
    
    func addObservable() {
        // 去粉丝页面
        vm.goFollowersView = { [weak self] in
            guard let self = self else { return }
            DDBurialPoint.shared.coreAction("ins_click_followers")
            let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
            if isLogin == false {
                // 没有登录  跳登录引导页
                DDRoute.shared.toLoginGuide()
                return
            }
            DDBurialPoint.shared.pageName("insios_userlist_followers")
            let userInfo = RealmDB.shared.getNewUserInfo() ?? DDUserInfo()
            let vc = DDAnalyticsPeopleViewController()
            vc.typeStr = "Followers".local()
            vc.isAstrictVisit = false
            vc.peopleArr = userInfo.followers.map({ $0 })
            guard !vc.peopleArr.isEmpty else { return }
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        // 去我的关注页面
        vm.goFollowingView = { [weak self] in
            guard let self = self else { return }
            DDBurialPoint.shared.coreAction("ins_click_following")
            let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
            if isLogin == false {
                // 没有登录  跳登录引导页
                DDRoute.shared.toLoginGuide()
                return
            }
            DDBurialPoint.shared.pageName("insios_userlist_following")
            let userInfo = RealmDB.shared.getNewUserInfo() ?? DDUserInfo()
            let vc = DDAnalyticsPeopleViewController()
            vc.typeStr = "Following".local()
            vc.isAstrictVisit = false
            vc.peopleArr = userInfo.following.map({ $0 })
            guard !vc.peopleArr.isEmpty else { return }
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        // 跳转到人员页面
        vm.goPeopleView = { [weak self] type in
            guard let self = self else { return }
            
            switch type {
            case .dailyNewFollowers:
                // 新增粉丝
                DDBurialPoint.shared.coreAction("ins_click_new")
            case .dailyLostFollowers:
                // 取关的粉丝
                DDBurialPoint.shared.coreAction("ins_click_lost")
            case .dailyProfileVisitors:
                // 主页访问量
                DDBurialPoint.shared.coreAction("ins_click_visitor")
            case .dontFollowMeBack:
                // 当前账号关注、但未关注当前账号的用户
                DDBurialPoint.shared.coreAction("ins_click_notfollowback")
            case .iDontFollowBack:
                // 关注当前账号、但当前账号未关注的用户
                DDBurialPoint.shared.coreAction("ins_click_idontfollow")
            case .whoBlockedMe:
                // 谁拉黑我
                DDBurialPoint.shared.coreAction("ins_click_blockme")
            case .blockedByMe:
                // 当前账号屏蔽的用户
                DDBurialPoint.shared.coreAction("ins_click_iblock")
            case .secretAdmirers:
                // 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人
                DDBurialPoint.shared.coreAction("ins_click_admire")
            case .mutualFollowing:
                // 当前账号关注的用户中、也关注了当前账号的用户
                DDBurialPoint.shared.coreAction("ins_click_mutual")
            case .deletedCommentsLikes:
                // 在拉到的帖子中，原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
                DDBurialPoint.shared.coreAction("ins_click_delete")
            }
            
            let userInfo = RealmDB.shared.getNewUserInfo() ?? DDUserInfo()
            
            let vc = DDAnalyticsPeopleViewController()
            vc.typeStr = type.titleString
            switch type {
            case .dailyNewFollowers:
                // 新增粉丝
                vc.peopleArr = userInfo.getNewFollowers()
                DDBurialPoint.shared.pageName("insios_userlist_new")
            case .dailyLostFollowers:
                // 取关的粉丝
                vc.peopleArr = userInfo.getLostFollowers()
                DDBurialPoint.shared.pageName("insios_userlist_lost")
            case .dailyProfileVisitors:
                // 主页访问量
                vc.peopleArr = userInfo.dailyProfileVisitorsList.map{ $0 }
                DDBurialPoint.shared.pageName("insios_userlist_visitor")
            case .dontFollowMeBack:
                // 当前账号关注、但未关注当前账号的用户
                vc.peopleArr = userInfo.getDontFollowMeBack()
                DDBurialPoint.shared.pageName("insios_userlist_notfollowback")
            case .iDontFollowBack:
                // 关注当前账号、但当前账号未关注的用户
                vc.peopleArr = userInfo.getIdontFollowBack()
                DDBurialPoint.shared.pageName("insios_userlist_idontfollow")
            case .whoBlockedMe:
                // 谁拉黑我
                vc.peopleArr = userInfo.whoBlockedMeList.map{ $0 }
                DDBurialPoint.shared.pageName("insios_userlist_blockme")
            case .blockedByMe:
                // 当前账号屏蔽的用户
                vc.peopleArr = userInfo.blockedArr.map{ $0 }
                DDBurialPoint.shared.pageName("insios_userlist_iblock")
            case .secretAdmirers:
                // 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人
                vc.peopleArr = userInfo.getSecretAdmirers()
                DDBurialPoint.shared.pageName("insios_userlist_admire")
            case .mutualFollowing:
                // 当前账号关注的用户中、也关注了当前账号的用户
                vc.peopleArr = userInfo.getMutualFollowing()
                DDBurialPoint.shared.pageName("insios_userlist_mutual")
            case .deletedCommentsLikes:
                // 在拉到的帖子中，原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
                vc.peopleArr = userInfo.deletedCommentsLikesList.map{ $0 }
                DDBurialPoint.shared.pageName("insios_userlist_delete")
            }
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        // 弹出订阅页面
        vm.goSubscribeVC = { [weak self] in
            guard let self = self else { return }
            vm.isShowVipPop = false
            debugPrint("订阅页面false")
            DispatchQueue.main.asyncAfter(wallDeadline: .now() + 0.1) {
                DDTool.pushIAPViewController()
            }
        }
        
        // ins 登录成功
        NotificationCenter.default.rx.notification(NSNotification.Name(kInsLoginSuccess))
            .throttle(.seconds(5), scheduler: MainScheduler.instance)
            .observe(on: MainScheduler.instance)
            .subscribe(onNext: { [weak self] _ in
                guard let self = self else { return }
                debugPrint("刷新数据-登录成功的通知")
                removeLoginView()
                vm.burialPointType = .login
                vm.getAnalyticsData()
                DDBurialPoint.shared.pageName("insios_analytics_logged")
            })
            .disposed(by: disposeBag)
        
        // 退出登录
        NotificationCenter.default.addObserver(forName: NSNotification.Name(rawValue: kInsLogout), object: nil, queue: .main) { [weak self] _ in
            guard let self = self else { return }
            DDBurialPoint.shared.pageName("insios_analytics_unlogged")
            addLoginView()
            loginVC.reload()
        }
        
        // 订阅成功
        NotificationCenter.default.rx.notification(NSNotification.Name(kUserIapSuccess), object: nil).withUnretained(self).subscribe { owner, notification in
            owner.vm.isShowVipPop = false
            debugPrint("订阅页面false")
        }.disposed(by: disposeBag)
        
        // 网络错误的信息
        NotificationCenter.default.rx.notification(NSNotification.Name(kInsNetworkError), object: nil).withUnretained(self).subscribe { owner, notification in
            if let userInfo = notification.userInfo {
                let error = userInfo["error"] as? String ?? ""
                owner.vm.isShowError = true
                owner.vm.errorString = error
                owner.vm.isLoading = false
            }
            
        }.disposed(by: disposeBag)
        
    }

}

enum DDBurialPointType {
        //登录    冷启动     手动点击
    case login, coldStart, manual, none
}

// MARK: Stories的ViewModel
class DDAnalyticsViewModel: ObservableObject {
    
    /// 埋点的类型
    var burialPointType: DDBurialPointType = .none
    
    /// 用户信息
    @Published var userInfo: DDUserInfo? = RealmDB.shared.getNewUserInfo()
    
    /// Analytics的数据arr
    @Published var analyticsArr = [AnalyticsListModel]()
    
    /// 正在加载
    @Published var isLoading = false
    
    /// 是否展示购买vip页面
    @Published var isShowVipPop: Bool = false
    
    /// 请求进度
    @Published var progress: Double = 0.0  // 值范围：0.0 – 1.0
    
    /// 上次更新的时间（分钟）
    @Published var lastUpdatedTime: Int = 0
    
    /// 弹出退出登录的提示
    @Published var isShowLogoutAlert = false
    
    /// show错误信息
    @Published var isShowError = false
    
    /// 错误信息
    @Published var errorString = ""
    
    /// 是否是vip
    @AppStorage("UserDefaults_isVip") var isVip: Bool = false
    
    /// 跳转到人员页面
    var goPeopleView: ((AnalyticsListType) -> Void)?
    
    /// 去粉丝页面
    var goFollowersView: (() -> Void)?
    
    /// 去我的关注页面
    var goFollowingView: (() -> Void)?
    
    /// 去订阅页面
    var goSubscribeVC : (() -> Void)?
    
    init() {
        self.setAnalyticsArr(DDUserInfo())
    }
    
    /// 获取上次更新的时间
    func getLastUpdatedTime() {
        let userInfo = RealmDB.shared.getAllNewUserInfo()
        if let `userInfo` = userInfo {
            let timeInterval = Date().timeIntervalSince1970 - userInfo.date.timeIntervalSince1970
            lastUpdatedTime = Int(timeInterval / 60.0)
        } else {
            lastUpdatedTime = 0
        }
    }
    
    
    /// 获取用户信息
    func getAnalyticsData() {
        if isLoading {
            return
        }
        
        debugPrint("刷新数据-getAnalyticsData方法内")
        
        isLoading = true
        
        DDInsDataTool.shared.getAnalyticsDataWithProgress { [weak self] netProgress in
            guard let self = self else { return }
            self.progress = netProgress
        } finish: { [weak self] userInfo in
            guard let self = self else { return }
            
            DispatchQueue.main.async { [weak self] in
                guard let self = self else { return }
                getLastUpdatedTime()
                self.isLoading = false
                self.userInfo = RealmDB.shared.getNewUserInfo()
                self.setAnalyticsArr(userInfo)
                if !DDVipTool.isVip {
                    debugPrint("显示VIP的提示框。。。")
                    self.isShowVipPop = true
                }
                if burialPointType == .login {
                    DDBurialPoint.shared.coreAction("ins_update_login")
                }
                if burialPointType == .coldStart {
                    DDBurialPoint.shared.coreAction("ins_update_coldstart")
                }
                if burialPointType == .manual {
                    DDBurialPoint.shared.coreAction("ins_update_manual")
                }
                burialPointType = .none
                
                DispatchQueue.main.asyncAfter(deadline: .now()+1.0) {
                    DDTapBackInterstitialManager.shared.showAd()
                }
                
                
            }
            
        } fail: { [weak self] in
            guard let self = self else { return }
            userInfo = nil
            setAnalyticsArr(DDUserInfo())
            isLoading = false
            logout()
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
                model.curValue = userInfo.dailyProfileVisitorsList.count
                model.changeValue = userInfo.dailyProfileVisitorsList.count
            case .dontFollowMeBack:
                // 当前账号关注、但未关注当前账号的用户
                model.curValue = userInfo.getDontFollowMeBack().count
                model.changeValue = userInfo.getDontFollowMeBackChange()
            case .iDontFollowBack:
                // 关注当前账号、但当前账号未关注的用户
                model.curValue = userInfo.getIdontFollowBack().count
                model.changeValue = userInfo.getIdontFollowBackChange()
            case .whoBlockedMe:
                // 谁拉黑了我
                model.curValue = userInfo.getWhoBlockedMe().count
                model.changeValue = userInfo.getWhoBlockedMeChange()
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
        let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
        if isLogin == false {
            // 没有登录  跳登录引导页
            DDRoute.shared.toLogin()
        } else {
            burialPointType = .manual
            getAnalyticsData()
            debugPrint("刷新数据-点击更新Analytics")
        }
    }
    
    /// 退出登录
    func logout() {
        // 删除数据库&清空Cookies
        DDCommon.shared.logout()
        // 清空数据
        userInfo = nil
        setAnalyticsArr(DDUserInfo())
        lastUpdatedTime = 0
    }
    
    func showLogin() {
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
            "Daily New Followers".local()
        case .dailyLostFollowers:
            "Daily Lost Followers".local()
        case .dailyProfileVisitors:
            "Daily Profile Visitors".local()
        case .dontFollowMeBack:
            "Don't Follow Me Back".local()
        case .iDontFollowBack:
            "I Don't Follow Back".local()
        case .whoBlockedMe:
            "Who Blocked Me".local()
        case .blockedByMe:
            "Blocked By Me".local()
        case .secretAdmirers:
            "Secret Admirers".local()
        case .mutualFollowing:
            "Mutual Following".local()
        case .deletedCommentsLikes:
            "Deleted Comments & Likes".local()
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
