//
//  DDAnalyticsPeopleViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/25.
//

import UIKit

class DDAnalyticsPeopleViewController: DDViewController, SwiftUIable {
    
    /// 人员信息
    var peopleArr = [any DDCommonPeopleAble]()
    
    /// 类型
    var typeStr: String = ""
    
    var vm = DDAnalyticsPeopleViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        addObservable()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        self.navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func commonInit() {
        vm.typeStr = self.typeStr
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
            self?.navigationController?.popViewController(animated: true)
        }
    }
}

// MARK: VM的数据
class DDAnalyticsPeopleViewModel: ObservableObject {
    
    /// 人员信息
    @Published var peopleArr = [any DDCommonPeopleAble]()
    
    /// 类型
    @Published var typeStr: String = ""
    
    var goBack: (() -> Void)?
    
    /// 关注用户
    /// - Parameter id: id
    func followUser(item: any DDCommonPeopleAble) {
        var copyItem = item
        DDApiRequest.share.followUser(id: item.id) { [weak self] response in
            guard let self = self else { return }
            if response == true {
                copyItem.isFollowed = true
                if let index = peopleArr.firstIndex(where: { $0.id == copyItem.id }) {
                    peopleArr[index] = copyItem
                }
            }
        }
    }
    
    /// 取消关注用户
    /// - Parameter id: id
    func unFollowUser(item: any DDCommonPeopleAble) {
        var copyItem = item
        DDApiRequest.share.unFollowUser(id: item.id) { [weak self] response in
            guard let self = self else { return }
            if response == true {
                copyItem.isFollowed = false
                if let index = peopleArr.firstIndex(where: { $0.id == copyItem.id }) {
                    peopleArr[index] = copyItem
                }
            }
        }
    }
    
    
}
