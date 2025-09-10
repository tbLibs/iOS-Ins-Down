//
//  DDOB1ViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import UIKit
import SwiftUI
import AVKit


class DDOB1ViewController: DDViewController, SwiftUIable {
    
    var ob1VM = DDOB1ViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
        addObservable()
        DDBurialPoint.shared.pageName("insios_OB2_intro1")
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func commonInit() {
        // 加载swiftUI
        let ob1View = DDOB1View(vm: ob1VM)
        setSwiftUIView(swiftUIView: ob1View)
        
    }
    
    /// 添加监听
    func addObservable() {
        ob1VM.clickNext = { [weak self] in
            let vc = DDSubscribePreviewController()
            self?.navigationController?.pushViewController(vc, animated: true)
        }
    }

}

struct OB1DataModel: Identifiable {
    var id = UUID()
    var videoName = ""
    var title = ""
}


class DDOB1ViewModel: ObservableObject {
    
    @Published var dataArr: [OB1DataModel] = [OB1DataModel]()
    
    /// 视频播放器的player
    @Published var player: AVPlayer = AVPlayer()
    
    var clickNext: (() -> Void)?
    
    init() {
        dataArr = [
            OB1DataModel(videoName: "banner1",
                         title: "Who Unfollowed, Visited, Blocked & More".local()),
            OB1DataModel(videoName: "banner2",
                         title: "Switch between accounts".local()),
            OB1DataModel(videoName: "banner3",
                         title: "Boost Your Profile".local()),
        ]
    }
    
    /// 开始播放
    func startPlay(model: OB1DataModel) {
        // 监听播放结束
        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                               object: nil,
                                               queue: .main) { [weak self] _ in
            guard let self = self else { return }
            player.seek(to: .zero)
            player.play()
        }
        
        // 监听 App 进入前台
        NotificationCenter.default.addObserver(
            forName: UIApplication.willEnterForegroundNotification,
            object: nil,
            queue: .main
        ) { [weak self] _ in
            guard let self = self else { return }
            player.play()
        }
        
        setPlayItem(videoName: model.videoName)
    }
    
    /// 设置视频的url
    /// - Parameter url: url
    func setPlayItem(videoName: String) {
        if let url = Bundle.main.url(forResource: videoName, withExtension: "mp4") {
            let playerItem = AVPlayerItem(url: url)
            if player.currentItem == nil {
                player = AVPlayer(playerItem: playerItem)
            } else {
                player.replaceCurrentItem(with: playerItem)
            }
            player.seek(to: .zero)
            player.play()
        }
    }
    
    /// 移除监听
    func removeObserver() {
        player.pause()
        NotificationCenter.default.removeObserver(self)
    }
    
    func pushNext() {
        clickNext?()
    }
    
}
