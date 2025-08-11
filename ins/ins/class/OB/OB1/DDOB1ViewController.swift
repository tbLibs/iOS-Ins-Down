//
//  DDOB1ViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import UIKit
import SwiftUI
import AVKit


class DDOB1ViewController: DDViewController, DDSwiftUIable {
    
    var ob1VM = DDOB1ViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: false)
    }
    
    func commonInit() {
        // 加载swiftUI
        let ob1View = DDOB1View(vm: ob1VM)
        setSwiftUIView(swiftUIView: ob1View)
    }

}

class OB1DataModel: Identifiable {
    var id = UUID()
    var videoName = ""
    var title = ""
}


class DDOB1ViewModel: ObservableObject {
    
    @Published var dataArr: [OB1DataModel] = [OB1DataModel]()
    
    /// 视频播放器的player
    @Published var player: AVPlayer = AVPlayer()
    
    init() {
        dataArr = [
            OB1DataModel()
        ]
    }
    
    /// 开始播放
    func startPlay() {
        NotificationCenter.default.addObserver(forName: .AVPlayerItemDidPlayToEndTime,
                                               object: nil,
                                               queue: .main) { [weak self] _ in
            guard let self = self else { return }
            player.seek(to: .zero)
            player.play()
        }
        setPlayItem(videoName: "banner1")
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
            player.play()
        }
    }
    
    /// 移除监听
    func removeObserver() {
        player.pause()
        NotificationCenter.default.removeObserver(self)
    }
    
}
