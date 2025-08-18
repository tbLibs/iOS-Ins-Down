//
//  DDSubscribePreviewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/15.
//

import UIKit
import SafariServices
import AlertToast

class DDSubscribePreviewController: DDViewController, SwiftUIable {

    var vm = DDSubscribePreviewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        addObservable()
    }
    
    func commonInit() {
        // 加载swiftUI
        let subscribePreviewView = DDSubscribePreview(vm: self.vm)
        setSwiftUIView(swiftUIView: subscribePreviewView)
    }
    
    /// 添加监听
    func addObservable() {
        
        vm.clickContinue = { [weak self] in
            let vc = DDSubscribeViewController()
            self?.navigationController?.pushViewController(vc, animated: true)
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


class DDSubscribePreviewModel: ObservableObject {
    
    var arr = [SubscribePreviewTipModel]()
    
    /// 价格
    @Published var priceStr = ""
    
    /// 是否loading
    @Published var isLaoding = false
    
    /// 展示错误信息
    @Published var showError = false
    
    /// 点击Continue
    var clickContinue: (() -> Void)?
    
    /// 点击Terms of Use
    var clickTermsofUse: (() -> Void)?
    
    /// 点击Privacy Policy
    var clickPrivacyPolicy: (() -> Void)?
    
    init() {
        arr = [
            SubscribePreviewTipModel(title: "Easy cancel during the trial", content: "You can cancel any time from the App Store."),
            SubscribePreviewTipModel(title: "Special trial price", content: "It’s actually 32% discounted price."),
            SubscribePreviewTipModel(title: "Just try it out", content: "For seven days and then make up your mind.")
        ]
    }
    
    /// 获取产品价格
    func getProductPrice() {
        isLaoding = true
        DYFStore.default().requestProduct(withIdentifier: weekly2_99) { [weak self] products , _ in
            let product = products?.first as? SKProduct
            let localePrice = DYFStore.default().localizedPrice(of: product)
            self?.priceStr = localePrice ?? ""
            self?.isLaoding = false
        } failure: { [weak self] error in
            debugPrint(error?.localizedDescription ?? "")
            self?.isLaoding = false
        }

    }
    
    /// 点击Restore
    func clickRestore() {
        isLaoding = true
        XYStore.default().restoreTransactions { [weak self] transactions in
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
        } failure: { [weak self] _ in
            self?.isLaoding = false
            self?.showError = true
        }
        
    }
    
}

struct SubscribePreviewTipModel: Identifiable {
    var id = UUID()
    var title = ""
    var content = ""
}
