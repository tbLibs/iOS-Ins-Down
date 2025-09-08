//
//  DDSubscribeViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/15.
//

import UIKit
import SafariServices

class DDSubscribeViewController: DDViewController, SwiftUIable {

    let vm = DDSubscribeViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        addObservable()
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
            DDSubscribeStreamModel(title: "Today", content: "Begin exploring all tools and features with unlimited access.", imageName: "sub_stream_0"),
            DDSubscribeStreamModel(title: "Day 3", content: "You will receive a reminder before your trial comes to an end.", imageName: "sub_stream_1"),
            DDSubscribeStreamModel(title: "Day 4", content: "Your subscription will start, and you will be charged.", imageName: "sub_stream_2")
        ]
    }
    
    /// 点击内购
    func clickPurchase() {
        self.isLaoding = true
        XYStore.default().addPayment(weekly4_99) { [weak self] transaction in
            DDIAPTool.shareInstance().checkPurchaseStatus()
            DispatchQueue.main.asyncAfter(deadline: .now()+2) {
                DispatchQueue.main.async {
                    if DDVipTool.isVip {
                        DDRoute.shared.setNormalRootVC()
                    } else {
                        self?.showError = true
                    }
                    self?.isLaoding = false
                }
            }
        } failure: { [weak self] transaction, error in
            self?.isLaoding = false
            self?.showError = true
        }

    }
    
}

struct DDSubscribeStreamModel: Identifiable {
    var id = UUID()
    var title = ""
    var content = ""
    var imageName = ""
}
