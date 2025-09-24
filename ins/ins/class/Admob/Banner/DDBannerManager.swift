//
//  DDBannerManager.swift
//  ins
//
//  Created by 陶博 on 2025/9/23.
//

import Foundation
import GoogleMobileAds
import SwiftUI

@objc class DDBannerManager: NSObject {
    
    @objc static let shared = DDBannerManager()
    
    @objc var bannerView: BannerView!
    
    required override init() {
        super.init()
        bannerView = BannerView()
        bannerView.adUnitID = bannerid
        bannerView.delegate = self
        bannerView.translatesAutoresizingMaskIntoConstraints = false
        loadBannerAd()
    }
    
    @objc func loadBannerAd() {
        // [START ad_size]
        // Request an anchored adaptive banner with a width of 375.
        bannerView.adSize = currentOrientationAnchoredAdaptiveBanner(width: KWidth)
        // [END ad_size]
        
        // [START load_ad]
        bannerView.load(Request())
        // [END load_ad]
    }
}

extension DDBannerManager: BannerViewDelegate {
    // [START banner_view_delegate_methods]
    func bannerViewDidReceiveAd(_ bannerView: BannerView) {
        print(#function)
    }
    
    func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: Error) {
        print(#function + ": " + error.localizedDescription)
    }
    
    func bannerViewDidRecordClick(_ bannerView: BannerView) {
        print(#function)
    }
    
    func bannerViewDidRecordImpression(_ bannerView: BannerView) {
        print(#function)
    }
    
    func bannerViewWillPresentScreen(_ bannerView: BannerView) {
        print(#function)
    }
    
    func bannerViewWillDismissScreen(_ bannerView: BannerView) {
        print(#function)
    }
    
    func bannerViewDidDismissScreen(_ bannerView: BannerView) {
        print(#function)
    }
}

// [START create_banner_view]
struct DDBannerViewContainer: UIViewRepresentable {
    typealias UIViewType = BannerView
    let adSize: AdSize
    
    init(_ adSize: AdSize) {
        self.adSize = adSize
    }
    
    func makeUIView(context: Context) -> BannerView {
        let banner = BannerView(adSize: adSize)
        // [START load_ad]
        banner.adUnitID = bannerid
        banner.load(Request())
        // [END load_ad]
        // [START set_delegate]
        banner.delegate = context.coordinator
        // [END set_delegate]
        return banner
    }
    
    func updateUIView(_ uiView: BannerView, context: Context) {}
    
    func makeCoordinator() -> BannerCoordinator {
        return BannerCoordinator(self)
    }
    // [END create_banner_view]
    
    class BannerCoordinator: NSObject, BannerViewDelegate {
        
        let parent: DDBannerViewContainer
        
        init(_ parent: DDBannerViewContainer) {
            self.parent = parent
        }
        
        // MARK: - GADBannerViewDelegate methods
        func bannerViewDidReceiveAd(_ bannerView: BannerView) {
            print("DID RECEIVE AD.")
        }
        
        func bannerView(_ bannerView: BannerView, didFailToReceiveAdWithError error: Error) {
            print("FAILED TO RECEIVE AD: \(error.localizedDescription)")
        }
    }
}
