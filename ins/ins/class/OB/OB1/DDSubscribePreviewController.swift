//
//  DDSubscribePreviewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/15.
//

import UIKit
import SafariServices
import AlertToast
import CYLTabBarController

class DDSubscribePreviewController: DDViewController, SwiftUIable {

    var vm = DDSubscribePreviewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        addObservable()
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
        DDBurialPoint.shared.pageName("insios_paywall_OB2")
        DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "enter_paywall",
                                                                    "source": "obpaywall"])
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
        let subscribePreviewView = DDSubscribePreview(vm: self.vm)
        setSwiftUIView(swiftUIView: subscribePreviewView)
    }
    
    /// 添加监听
    func addObservable() {
        
        vm.clickX = { [weak self] in
            guard let self = self else { return }
            let vc = DDSubscribeViewController()
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        vm.clickContinue = { [weak self] in
            guard let self = self else { return }
            vm.clickPurchase { result in
                if !result {
                    let vc = DDSubscribeViewController()
                    self.navigationController?.pushViewController(vc, animated: true)
                } else {
                    DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "sub_success",
                                                                                "source": "obpaywall",
                                                                                "type": "week",
                                                                                "product_id": weekly4_99])
                }
            }
            
        }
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


class DDSubscribePreviewModel: DDSubscribeBasicViewModel {
    
    var arr = [SubscribePreviewTipModel]()
    
    /// 点击X
    var clickX: (() -> Void)?
    
    /// 点击Continue
    var clickContinue: (() -> Void)?
    
    /// 点击Terms of Use
    var clickTermsofUse: (() -> Void)?
    
    /// 点击Privacy Policy
    var clickPrivacyPolicy: (() -> Void)?
    
    override init() {
        arr = [
            SubscribePreviewTipModel(title: "Easy cancel during the trial".local(), content: "You can cancel any time from the App Store.".local()),
            SubscribePreviewTipModel(title: "Special trial price".local(), content: "It’s actually 32% discounted price.".local()),
            SubscribePreviewTipModel(title: "Just try it out".local(), content: "For seven days and then make up your mind.".local())
        ]
    }
    
    
    
}

struct SubscribePreviewTipModel: Identifiable {
    var id = UUID()
    var title = ""
    var content = ""
}
