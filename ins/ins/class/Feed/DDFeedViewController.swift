//
//  DDFeedViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import UIKit
import RealmSwift
import SwiftUI

class DDFeedViewController: DDViewController, SwiftUIable {

    var vm = DDFeedViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
        addObservable()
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
        vm = DDFeedViewModel()
        let swiftUIView = DDFeedView(vm: vm)
        setSwiftUIView(swiftUIView: swiftUIView)
    }
    
    func addObservable() {
        vm.clickPostsItem = { [weak self] post in
            guard let self = self else { return }
            DDBurialPoint.shared.pageName("insios_stories_postdetail")
            let vc = DDPostsInfoViewController()
            vc.postInfo = post
            self.navigationController?.pushViewController(vc, animated: true)
        }
        vm.clickStoriesItem = { [weak self] stories in
            guard let self = self else { return }
            DDBurialPoint.shared.pageName("insios_stories_storydetail")
            let vc = DDStoriesInfoViewController()
            vc.storiesInfo = stories
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
        // 退出登录
        NotificationCenter.default.addObserver(forName: NSNotification.Name(kInsLoginSuccess), object: nil, queue: .main) { [weak self] _ in
            guard let self = self else { return }
            vm.getPostsStoriesData()
        }
        
        // 退出登录
        NotificationCenter.default.addObserver(forName: NSNotification.Name(kInsLogout), object: nil, queue: .main) { [weak self] _ in
            guard let self = self else { return }
            vm.postsDataSource = []
            vm.storiesDataSource = []
        }
        
    }

}

/// Stories的ViewModel
class DDFeedViewModel: ObservableObject {
    
    /// 帖子的数据源
    @Published var postsDataSource = [DDPostsModel]()
    
    /// posts选中的筛选时间
    @Published var postsSelectRecent: DDRecentType = .oneWeek
    
    /// posts选中的排序规则
    @Published var postsSelectSort: DDPostsSortType = .date
    
    /// posts点击的排序类型（recent/sort）
    @Published var postsScreeningType: DDScreeningType = .Recent
    
    /// stories的数据源
    @Published var storiesDataSource = [DDStoriesModel]()
    
    /// stories选中的排序规则
    @Published var storiesSelectSort: DDStoriesSortType = .date
    
    /// 是否展示登录的提示框
    @Published var isShowoLoginPop: Bool = false
    
    /// posts下拉刷新
    @Published var postsHeaderRefreshing = false
    
    /// posts上拉加载更多
    @Published var postsFooterRefreshing = false
    
    /// posts上拉加载更多 没有更多数据
    @Published var postsNoMore = false
    
    /// 模糊度
    @Published var blurRadius: CGFloat = 0.0
    
    /// 是否是vip
    @AppStorage("UserDefaults_isVip") var isVip: Bool = false
    
    /// 帖子的max_id
    var posts_next_max_id: String? = nil
    
    /// 点击帖子的回调
    var clickPostsItem: ((DDPostsModel) -> Void)?
    
    /// 点击stories的回调
    var clickStoriesItem: ((DDStoriesModel) -> Void)?
    
    
    init() {
        getPostsStoriesData()
    }
    
    func getPostsStoriesData() {
        getPostsData()
        getStoriesData()
    }
    
    /// 获取帖子
    func getPostsData() {
        DDApiRequest.share.getUserPosts(posts_next_max_id) { [weak self] response in
            guard let self = self else { return }
            postsDataSource = response.items ?? []
//            if posts_next_max_id == nil {
//                postsDataSource = response.items ?? []
//            } else {
//                postsDataSource = (response.items ?? []).reduce(into: postsDataSource) { $0.append($1) } // 拼接数据
//            }
//            posts_next_max_id = response.next_max_id
            recentPosts() // 筛选
            sortPosts() // 排序
            postsHeaderRefreshing = false
        } fail: { [weak self] response in
            guard let self = self else { return }
            postsHeaderRefreshing = false
            postsDataSource = []
        }
    }
    
    /// 获取Stories
    func getStoriesData() {
        DDApiRequest.share.getUserStoriesList { [weak self] response in
            guard let self = self else { return }
            storiesDataSource = response
            sortStories() // 排序
        } fail: { [weak self] response in
            guard let self = self else { return }
            storiesDataSource = []
        }
    }
    
    /// 筛选posts
    func recentPosts() {
        let now = Date().timeIntervalSince1970 // 当前毫秒时间戳
        let ago = now - postsSelectRecent.timestamp
        postsDataSource = postsDataSource
            .filter { model in
                // 按时间筛选
                model.taken_at >= ago
            }
    }
    
    /// 排序posts
    func sortPosts() {
        switch postsSelectSort {
        case .date:
            // 按时间排序
            postsDataSource = postsDataSource.sorted { $0.taken_at > $1.taken_at }
        case .mostLiked:
            // 按点赞排序  高->低
            postsDataSource = postsDataSource.sorted { $0.like_count > $1.like_count }
        case .leastLiked:
            // 按点赞排序  低->高
            postsDataSource = postsDataSource.sorted { $0.like_count < $1.like_count }
        case .mostComments:
            // 按评论排序  高->低
            postsDataSource = postsDataSource.sorted { $0.comment_count > $1.comment_count }
        case .leastComments:
            // 按评论排序  低->高
            postsDataSource = postsDataSource.sorted { $0.comment_count < $1.comment_count }
        }
    }
    
    /// 排序Stories
    func sortStories() {
        switch storiesSelectSort {
        case .date:
            storiesDataSource = storiesDataSource.sorted { $0.taken_at > $1.taken_at }
        case .mostViewed:
            // 按点赞排序  高->低
            storiesDataSource = storiesDataSource.sorted { $0.taken_at > $1.taken_at }.sorted { $0.total_viewer_count > $1.total_viewer_count }
        case .leastViewed:
            // 按点赞排序  低->高
            storiesDataSource = storiesDataSource.sorted { $0.taken_at > $1.taken_at }.sorted { $0.total_viewer_count < $1.total_viewer_count }
        }
    }
    
    /// 获取posts图片的url
    /// - Parameter post: post
    /// - Returns: 图片
    func getPostImageUrl(_ post: DDPostsModel) -> String {
        post.image_versions2?.candidates.first?.url ?? ""
    }
    
    /// 是否有视频
    func isHaveVideo(_ post: DDPostsModel) -> Bool {
        post.carousel_media.first { $0.media_type == 2 } != nil
    }
    
    /// 获取帖子点赞的总数量
    func getPostsLikesCount() -> Int {
        postsDataSource.reduce(0) { $0 + $1.like_count }
    }
    
    /// 获取帖子的所有评论数量
    func getPostsCommentsCount() -> Int {
        postsDataSource.reduce(0) { $0 + $1.comment_count }
    }
    
    /// 获取Stories图片的url
    /// - Parameter storie: storie
    /// - Returns: 图片
    func getStorieImageUrl(_ storie: DDStoriesModel) -> String {
        storie.image_versions2?.candidates.first?.url ?? ""
    }
    
    /// 获取单个Stories的预览量
    /// - Parameter post: storie
    /// - Returns: 图片
    func getStorieViewCount(_ storie: DDStoriesModel) -> Int {
        storie.total_viewer_count
    }
    
    /// 获取Stories总数量
    func getStoriesCount() -> Int {
        storiesDataSource.count
    }
    
    /// 获取Stories的总预览量
    func getStoriesTotalViewsCount() -> Int {
        storiesDataSource.reduce(0) { $0 + $1.total_viewer_count }
    }
    
    /// 点击登录
    func clickLogin() {
        isShowoLoginPop = false
        DispatchQueue.main.asyncAfter(deadline: .now()+0.2) {
            DDRoute.shared.toLogin()
        }
    }
    
    /// 获取模糊度
    /// - Returns: 模糊度
    func setBlurRadius() {
        let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
        blurRadius = isLogin ? 0.0 : 5.0
    }
    
}

// Feed类型
enum FeedTabType: String, CaseIterable {
    case Posts, Stories
}

/// 点击的排序类型
enum DDScreeningType: String {
    //  时间排序   排序规则
    case Recent, Sort
}

/// 筛选的时间类型
enum DDRecentType: CaseIterable {
    case oneWeek,
         oneMonth,
         threeMonth,
         sixMonth,
         oneYear
    
    var title: String {
        switch self {
        case .oneWeek:
            "1 week".local()
        case .oneMonth:
            "1 month".local()
        case .threeMonth:
            "3 months".local()
        case .sixMonth:
            "6 months".local()
        case .oneYear:
            "1 year".local()
        }
    }
    
    /// 获取对应时长的总毫秒数
    var timestamp: TimeInterval {
        switch self {
        case .oneWeek:
            7 * 24 * 60 * 60
        case .oneMonth:
            30 * 24 * 60 * 60
        case .threeMonth:
            3 * 30 * 24 * 60 * 60
        case .sixMonth:
            6 * 30 * 24 * 60 * 60
        case .oneYear:
            365 * 24 * 60 * 60
        }
    }
    
}

/// posts排序的类型
enum DDPostsSortType: CaseIterable {
    //  时间倒序
    case date,
         //点赞高-低排序
         mostLiked,
         //点赞低-高排序
         leastLiked,
         //评论高-低排序
         mostComments,
         //评论低-高排序
         leastComments
    
    var title: String {
        switch self {
        case .date:
            "Date".local()
        case .mostLiked:
            "Most Liked".local()
        case .leastLiked:
            "Least Liked".local()
        case .mostComments:
            "Most Comments".local()
        case .leastComments:
            "Least Comments".local()
        }
    }
}

/// stories排序的类型
enum DDStoriesSortType: CaseIterable {
    //  时间倒序
    case date,
         //预览高-低排序
         mostViewed,
         //预览低-高排序
         leastViewed
    
    var title: String {
        switch self {
        case .date:
            "Date".local()
        case .mostViewed:
            "Most Viewed".local()
        case .leastViewed:
            "Least Viewed".local()
        }
    }
}
