//
//  DDSubscribeBasicViewModel.swift
//  ins
//
//  Created by 陶博 on 2025/8/18.
//

import Foundation
import SwiftUI


class DDSubscribeBasicViewModel: ObservableObject {
    /// 价格
    @Published var priceStr = ""
    
    /// 是否loading
    @Published var isLaoding = false
    
    /// 展示错误信息
    @Published var showError = false
    
    /// 获取产品价格
    func getProductPrice() {
        isLaoding = true
        DYFStore.default().requestProduct(withIdentifier: weekly4_99) { [weak self] products , _ in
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
    
    /// 点击内购
    func clickPurchase(result: @escaping ((Bool)->Void)) {
        self.isLaoding = true
        XYStore.default().addPayment(weekly4_99) { [weak self] transaction in
            DDIAPTool.shareInstance().checkPurchaseStatus()
            DispatchQueue.main.asyncAfter(deadline: .now()+2) {
                DispatchQueue.main.async {
                    if DDVipTool.isVip {
                        
                        SKPaymentQueue.default().finishTransaction(transaction!)
                        DDRoute.shared.setNormalRootVC()
                        result(true)
                    } else {
                        self?.showError = true
                        result(false)
                    }
                    self?.isLaoding = false
                }
            }
        } failure: { [weak self] transaction, error in
            self?.isLaoding = false
            self?.showError = true
            result(false)
        }

    }
}

