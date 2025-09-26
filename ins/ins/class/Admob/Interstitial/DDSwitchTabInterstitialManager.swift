//
//  DDSwitchTabInterstitialManager.swift
//  ins
//
//  Created by 陶博 on 2025/9/24.
//

import Foundation
import GoogleMobileAds


class DDSwitchTabInterstitialManager: NSObject {
    
    static let shared = DDSwitchTabInterstitialManager()
    
    var interstitial: InterstitialAd?
    
    /// 加载成功
    var loadSuccess : (() -> Void)?
    
    required override init() {
        super.init()
        
    }
    func loadAd() {
        Task {
            await loadInterstitialTask()
        }
    }
    
    // [START load_interstitial]
    fileprivate func loadInterstitialTask() async {
        do {
            interstitial = try await InterstitialAd.load(with: switchTabInterstitialid, request: Request())
            // [START set_the_delegate]
            interstitial?.fullScreenContentDelegate = self
            // [END set_the_delegate]
            let `cpopyLoadSuccess` = self.loadSuccess
            DispatchQueue.main.async {
                cpopyLoadSuccess?()
            }
        } catch {
            print("Failed to load interstitial ad with error: \(error.localizedDescription)")
        }
    }
    
    /// 展示插屏广告
    func showAd() {
        if DDVipTool.isVip {
            return
        }
        
        if DDCommon.shared.isInterstitialShowing {
            return
        }
        if let ad = interstitial {
            DispatchQueue.main.async {
                ad.present(from: nil)
            }
        } else {
            loadAd()
        }
    }
    
}

//MARK: - GADFullScreenContentDelegate
extension DDSwitchTabInterstitialManager: FullScreenContentDelegate {
    // [START ad_events]
    func adDidRecordImpression(_ ad: FullScreenPresentingAd) {
        print("switchtab-FullScreenContentDelegate\(#function) called")
    }
    
    func adDidRecordClick(_ ad: FullScreenPresentingAd) {
        print("switchtab-FullScreenContentDelegate\(#function) called")
    }
    
    func ad(_ ad: FullScreenPresentingAd, didFailToPresentFullScreenContentWithError error: Error) {
        print("switchtab-FullScreenContentDelegate\(#function) called with error: \(error.localizedDescription)")
        // Clear the interstitial ad.
        interstitial = nil
        loadAd()
    }
    
    func adWillPresentFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("switchtab-FullScreenContentDelegate\(#function) called")
        DDCommon.shared.isInterstitialShowing = true
    }
    
    func adWillDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("switchtab-FullScreenContentDelegate\(#function) called")
        DDCommon.shared.isInterstitialShowing = false
    }
    
    func adDidDismissFullScreenContent(_ ad: FullScreenPresentingAd) {
        print("switchtab-FullScreenContentDelegate\(#function) called")
        // Clear the interstitial ad.
        interstitial = nil
        loadAd()
    }
}

