//
//  DDPostsInfoViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/28.
//

import UIKit
import AVFoundation
import AVKit

class DDPostsInfoViewController: DDViewController, SwiftUIable {

    var vm = DDPostsInfoViewModel()
    
    /// post的数据
    var postInfo = DDPostsModel()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        addObservable()
        self.navigationController?.interactivePopGestureRecognizer?.isEnabled = false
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
        vm = DDPostsInfoViewModel()
        vm.postInfo = self.postInfo
        let swiftUIView = DDPostsInfoView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    func addObservable() {
        vm.goBack = { [weak self] in
            DDTapBackInterstitialManager.shared.showAd()
            self?.navigationController?.popViewController(animated: true)
        }
    }
}

class DDPostsInfoViewModel: ObservableObject {
    
    @Published var postInfo = DDPostsModel()
    
    @Published var player: AVPlayer?
    
    /// 返回
    var goBack: (() -> Void)?
    
    
    func getTimeString() -> String {
        // taken_at 是秒级时间戳 (10 位)
        let timestamp = postInfo.taken_at
        let date = Date(timeIntervalSince1970: TimeInterval(timestamp))
        // 格式化输出
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd"
        formatter.timeZone = .current // 本地时间
        return formatter.string(from: date)
    }
    
    /// 开始播放
    func startPlay(url: String) {
        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                               object: nil,
                                               queue: .main) { [weak self] _ in
            guard let self = self else { return }
            player?.seek(to: .zero)
            player?.play()
        }
        // 监听 App 进入前台
        NotificationCenter.default.addObserver(
            forName: UIApplication.willEnterForegroundNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            guard let self = self else { return }
            player?.play()
        }
        setPlayItem(url: url)
    }
    
    func setPlayItem(url: String) {
        let playerItem = AVPlayerItem(url: URL(string: url)!)
        
        if player?.currentItem == nil {
            player = AVPlayer(playerItem: playerItem)
        } else {
            player?.replaceCurrentItem(with: playerItem)
        }
        player?.seek(to: .zero)
        player?.play()
    }
    
    /// 移除监听
    func removeObserver() {
//        player?.pause()
//        NotificationCenter.default.removeObserver(self)
    }
    
    /// 获取单图片的url
    /// - Parameter feedMedia: 资源
    /// - Returns: url
    func getSingleImageUrl() -> String? {
        postInfo.image_versions2?.candidates.first?.url
    }
    
    /// 获取单视频的url
    /// - Parameter feedMedia: 资源
    /// - Returns: url
    func getSingleVideoUrl() -> String? {
        postInfo.video_versions.first?.url
    }
    
    /// 获取多资源中的视频url
    /// - Parameter feedMedia: 资源
    /// - Returns: url
    func getMultipleVideoUrl(_ feedMedia: DDCarouselMedia) -> String? {
        feedMedia.video_versions.first?.url
    }
    
    /// 获取多资源中的图片url
    /// - Parameter feedMedia: 资源
    /// - Returns: url
    func getMultipleImageUrl(_ feedMedia: DDCarouselMedia) -> String? {
        feedMedia.image_versions2?.candidates.first?.url
    }
    
}

