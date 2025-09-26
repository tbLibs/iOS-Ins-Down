//
//  DDAnalyticsPeopleViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/25.
//

import UIKit
import RxSwift
import RxCocoa
import SwiftUI

class DDAnalyticsPeopleViewController: DDViewController, SwiftUIable {
    
    let disposeBag = DisposeBag()
    
    /// 人员信息
    var peopleArr = [any DDCommonPeopleAble]()
    
    /// 类型
    var typeStr: String = ""
    
    /// 是否根据vip来限制访问
    var isAstrictVisit = true
    
    var vm = DDAnalyticsPeopleViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        addObservable()
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func commonInit() {
        vm.typeStr = self.typeStr
        vm.isAstrictVisit = self.isAstrictVisit
        // 给数据源添加是否关注的状态
        vm.peopleArr = self.peopleArr.map { peopleAble in
            var copyPeopleAble = peopleAble
            if let following = RealmDB.shared.getNewUserInfo()?.following {
                let isFollowed = following.contains { $0.id == peopleAble.id }
                copyPeopleAble.isFollowed = isFollowed
            }
            return copyPeopleAble
        }
        
        let swiftUIView = DDAnalyticsPeopleView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    func addObservable() {
        vm.goBack = { [weak self] in
            DDTapBackInterstitialManager.shared.showAd()
            self?.navigationController?.popViewController(animated: true)
        }
        // 内购成功
        NotificationCenter.default.rx
            .notification(Notification.Name(kUserIapSuccess))
            .observe(on: MainScheduler.instance).subscribe { [weak self] _ in
                guard let self = self else { return }
                vm.peopleArr = self.peopleArr
        }.disposed(by: disposeBag)
    }
}

// MARK: VM的数据
class DDAnalyticsPeopleViewModel: ObservableObject {
    
    /// 人员信息
    @Published var peopleArr = [any DDCommonPeopleAble]()
    
    /// loading状态（根据username+fullname）
    @Published var loadingUsernames = [String]()
    
    /// 类型
    @Published var typeStr: String = ""
    
    /// 是否根据vip来限制访问
    @Published var isAstrictVisit = true
    
    /// 展示错误的信息
    @Published var showError = false
    
    /// 是否是vip
    @AppStorage("UserDefaults_isVip") var isVip: Bool = false
    
    var goBack: (() -> Void)?
    
    /// // 关注和取消关注
    /// - Parameter item: item
    func followOrUnFollowUser(item: any DDCommonPeopleAble) {
        
        if isAstrictVisit {
            if !DDVipTool.isVip {
                DDTool.pushIAPViewController()
                return
            }
        }
        DDBurialPoint.shared.coreAction("ins_userlist_followbtn")
        if item.isFollowed == true {
            unFollowUser(item: item)
        } else {
            followUser(item: item)
        }
    }
    
    /// 列表滑动
    func slideList() {
        if isAstrictVisit {
            if !DDVipTool.isVip {
                DDTool.pushIAPViewController()
                return
            }
        }
    }
    
    /// 去ins的用户首页
    /// - Parameter username: username
    func toInstagramFor(username: String) {
        if isAstrictVisit {
            if !DDVipTool.isVip {
                DDTool.pushIAPViewController()
                return
            }
        }
        DDBurialPoint.shared.coreAction("ins_jumptoins_fromuserlist")
        DDRoute.shared.toInstagramFor(username: username)
    }
    
    /// 获取模糊度
    /// - Returns: 模糊度
    func getBlurRadius() -> CGFloat {
        if isAstrictVisit {
            return DDVipTool.isVip ? 0.0 : 5.0
        } else {
            return 0
        }
    }
    
    /// 关注用户
    /// - Parameter id: id
    func followUser(item: any DDCommonPeopleAble) {
        loadingUsernames.append(item.combineId)
        var copyItem = item
        DDApiRequest.share.followUser(id: item.id) { [weak self] response in
            guard let self = self else { return }
            copyItem.isFollowed = true
            if let index = peopleArr.firstIndex(where: { $0.id == copyItem.id }) {
                peopleArr[index] = copyItem
            }
            loadingUsernames.removeAll { $0 == item.combineId }
        } fail: { [weak self] _ in
            guard let self = self else { return }
            showError = true
            loadingUsernames.removeAll { $0 == item.combineId }
        }
    }
    
    /// 取消关注用户
    /// - Parameter id: id
    func unFollowUser(item: any DDCommonPeopleAble) {
        loadingUsernames.append(item.combineId)
        var copyItem = item
        DDApiRequest.share.unFollowUser(id: item.id) { [weak self] response in
            guard let self = self else { return }
            copyItem.isFollowed = false
            if let index = peopleArr.firstIndex(where: { $0.id == copyItem.id }) {
                peopleArr[index] = copyItem
            }
            loadingUsernames.removeAll { $0 == item.combineId }
        } fail: { [weak self] _ in
            guard let self = self else { return }
            showError = true
            loadingUsernames.removeAll { $0 == item.combineId }
        }
    }
    
    
}
