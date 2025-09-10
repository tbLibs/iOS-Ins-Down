//
//  DDSubscribeViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/15.
//

import UIKit
import SafariServices
import CYLTabBarController

class DDSubscribeViewController: DDViewController, SwiftUIable {

    let vm = DDSubscribeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        addObservable()
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        DDBurialPoint.shared.pageName("insios_paywall_howftwork")
        DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "enter_paywall",
                                                                    "source": "howftwork"])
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
        // 加载swiftUI
        let view = DDSubscribeView(vm: self.vm)
        setSwiftUIView(swiftUIView: view)
    }
    
    /// 添加监听
    func addObservable() {
        vm.clickTermsofUse = { [weak self] in
            let url = URL(string: "https://www.seamobitech.com/about/repost_tos.html")
            let safariViewController = SFSafariViewController(url: url!)
            self?.present(safariViewController, animated: true)
        }
        vm.clickPrivacyPolicy = { [weak self] in
            let url = URL(string: "https://www.seamobitech.com/about/repost_privacy.html")
            let safariViewController = SFSafariViewController(url: url!)
            self?.present(safariViewController, animated: true)
        }
        
    }

}

class DDSubscribeViewModel: DDSubscribeBasicViewModel {
    
    var streamArr = [DDSubscribeStreamModel]()
    
    /// 点击Terms of Use
    var clickTermsofUse: (() -> Void)?
    
    /// 点击Privacy Policy
    var clickPrivacyPolicy: (() -> Void)?
    
    override init() {
        streamArr = [
            DDSubscribeStreamModel(title: "Today".local(), content: "Begin exploring all tools and features with unlimited access.".local(), imageName: "sub_stream_0"),
            DDSubscribeStreamModel(title: "Day 3".local(), content: "You will receive a reminder before your trial comes to an end.".local(), imageName: "sub_stream_1"),
            DDSubscribeStreamModel(title: "Day 4".local(), content: "Your subscription will start, and you will be charged.".local(), imageName: "sub_stream_2")
        ]
    }
    
    
    
}

struct DDSubscribeStreamModel: Identifiable {
    var id = UUID()
    var title = ""
    var content = ""
    var imageName = ""
}
