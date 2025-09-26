//
//  DDStoriesInfoViewController.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import UIKit
import AVFoundation

class DDStoriesInfoViewController: DDViewController, SwiftUIable {

    var vm = DDStoriesInfoViewModel()
    
    /// stories的数据
    var storiesInfo = DDStoriesModel()
    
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
        vm = DDStoriesInfoViewModel()
        vm.storiesInfo = self.storiesInfo
        let swiftUIView = DDStoriesInfoView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    func addObservable() {
        vm.goBack = { [weak self] in
            DDTapBackInterstitialManager.shared.showAd()
            self?.navigationController?.popViewController(animated: true)
        }
    }

}


class DDStoriesInfoViewModel: ObservableObject {
    /// stories的数据
    @Published var storiesInfo = DDStoriesModel()
    
    @Published var player: AVPlayer?
    
    /// 返回
    var goBack: (() -> Void)?
    
    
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
    
    func getTimeString() -> String {
        let timestamp = storiesInfo.taken_at
        let postDate = Date(timeIntervalSince1970: TimeInterval(timestamp))
        let now = Date()
        let interval = now.timeIntervalSince(postDate) // 秒为单位
        
        let minutes = interval / 60
        if minutes < 60 {
            let mins = Int(ceil(minutes))
            return "\(mins) minute\(mins > 1 ? "s" : "") ago"
        } else {
            let hours = Int(floor(minutes / 60))
            return "\(hours) hour\(hours > 1 ? "s" : "") ago"
        }
    }
    
    /// 获取单图片的url
    /// - Parameter feedMedia: 资源
    /// - Returns: url
    func getSingleImageUrl() -> String? {
        storiesInfo.image_versions2?.candidates.first?.url
    }
    
    /// 获取单视频的url
    /// - Parameter feedMedia: 资源
    /// - Returns: url
    func getSingleVideoUrl() -> String? {
        storiesInfo.video_versions.first?.url
    }
}
