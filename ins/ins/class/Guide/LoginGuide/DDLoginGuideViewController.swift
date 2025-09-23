//
//  DDLoginGuideViewController.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import UIKit

class DDLoginGuideViewController: DDViewController, SwiftUIable {

    var vm = DDLoginGuideViewModel()
    
    /// dismiss后时候弹出登录页
    var isShowLogin = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        addObservable()
        DDBurialPoint.shared.pageName("insios_login_guide")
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
        vm = DDLoginGuideViewModel()
        let swiftUIView = DDLoginGuideView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    func addObservable() {
        vm.clickGoBack = { [weak self] in
            guard let self = self else { return }
            dismiss()
        }
        vm.showLoginVC = { [weak self] in
            guard let self = self else { return }
            self.dismiss(animated: true) {
                if self.isShowLogin {
                    DDRoute.shared.toLogin()
                }
            }
        }
    }

}


class DDLoginGuideViewModel: ObservableObject {
    
    @Published var guideArr = [DDLoginGuideModel]()
    
    var clickGoBack: (() -> Void)?
    
    /// 弹出登录页面
    var showLoginVC : (() -> Void)?
    
    init() {
        guideArr = [
            DDLoginGuideModel(imageName: "login_guide_0", title: "Secret admirers".local()),
            DDLoginGuideModel(imageName: "login_guide_1", title: "Don't follow me back".local()),
            DDLoginGuideModel(imageName: "login_guide_2", title: "Who Blocked Me".local()),
            DDLoginGuideModel(imageName: "login_guide_3", title: "Mass Unfollow".local()),
            DDLoginGuideModel(imageName: "login_guide_4", title: "Analysis & Insights".local()),
        ]
    }
}

struct DDLoginGuideModel: Identifiable {
    var id = UUID()
    var imageName = ""
    var title = ""
}
