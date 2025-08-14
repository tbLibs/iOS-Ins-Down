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
        getUserInfoData()
        
//        let isLogin: Bool = DDUserDefaults.getValue(forKey: "USER_INS_login") as? Bool ?? false
//        if isLogin == false {
//            DDRoute.shared.toLogin { [weak self] in
//                self?.getUserInfoData()
//            }
//        } else {
//            getUserInfoData()
//        }
        
    }
    
    func commonInit() {
        let swiftUIView = DDAnalyticsView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    /// 获取用户信息
    func getUserInfoData() {
        DDInsDataTool.shared.getAnalyticsData()
    }
    
    override func goIapVC() {
        vm.login()
    }

}

// MARK: Stories的ViewModel
class DDAnalyticsViewModel: ObservableObject {
    
    /// 用户信息
    @Published var userInfo = DDUserInfo()
    
    /// 保存信息到数据库中
    func saveDataToDB() {
        RealmDB.shared.configRealm()
        RealmDB.shared.addDataToRealmDB(userInfo)
        openDb()
    }
    
    func openDb() {
        let realm = try! Realm()
        let all = realm.objects(DDUserInfo.self)
        debugPrint(all)
        let model = all.last
        userInfo = model ?? DDUserInfo()
    }
    
    func login() {
        DDRoute.shared.toLogin()
    }
    
}
