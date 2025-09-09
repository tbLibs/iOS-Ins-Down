//
//  RealmDB.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import Foundation
import RealmSwift
import ObjectMapper
import ObjectMapper_Realm

class RealmDB {
    static let shared = RealmDB()
    
    /// 配置数据库
    func configRealm() {
//        let userName = DDApiTool.share.userId //用户名
        let userName = "0" //用户名
        let relamName = "realm_\(userName)"
        
        var config = Realm.Configuration(schemaVersion: 1) { migration, oldSchemaVersion in
            if (oldSchemaVersion < 1) {
                // 什么都不要做！Realm 会自行检测新增和需要移除的属性，然后自动更新硬盘上的数据库架构
            }
        }
        config.fileURL!.deleteLastPathComponent()
        config.fileURL!.appendPathComponent(relamName)
        config.fileURL!.appendPathExtension("realm")
        Realm.Configuration.defaultConfiguration = config
        let _ = try! Realm()
        
    }
    
    
    
}
// MARK: 操作数据库的方法（增删改查）
extension RealmDB {
    
    /// 添加一条数据到数据库
    /// - Parameter model: 当前数据
    public func addDataToRealmDB(_ model: Object) {
        let realm = try! Realm()
        try! realm.write {
            realm.add(model, update: .all)
        }
    }
    
    /// 获取上个自然日的用户信息
    /// - Returns: 信息
    func getOldUserInfo() -> DDUserInfo? {
        let realm = try! Realm()
        let result = realm.objects(DDUserInfo.self)
        let today = Calendar.current.startOfDay(for: Date())
        
        return result.where {
            // 获取上个自然日的所有数据
            $0.date < today
        }
        // 再过滤出最大日期的数据
        .sorted(byKeyPath: "date", ascending: false)
        .first
    }
    
    /// 获取今天最新的用户信息
    /// - Returns: 信息
    func getNewUserInfo() -> DDUserInfo? {
        let realm = try! Realm()
        let result = realm.objects(DDUserInfo.self)
        let today = Calendar.current.startOfDay(for: Date())
        
        let data = result.where {
            // 获取今天的所有数据
            $0.date > today
        }
        // 再过滤出最大日期的数据
        .sorted(byKeyPath: "date", ascending: false)
        .first
        return data
    }
    
    /// 在全部的数据中获取最新的用户信息
    /// - Returns: 用户信息
    func getAllNewUserInfo() -> DDUserInfo? {
        let realm = try! Realm()
        let result = realm.objects(DDUserInfo.self)
        let data = result
            // 过滤出最大日期的数据
            .sorted(byKeyPath: "date", ascending: false)
            .first
        return data
    }
    
    /// 删除数据库
    func deleteDB() {
        let realm = try! Realm()
        try! realm.write {
            realm.deleteAll()
        }
//        let config = Realm.Configuration.defaultConfiguration
//        let _ = try? Realm.deleteFiles(for: config)
    }
}


/// 用户的信息
class DDUserInfo: Object, Mappable {
    
    /// 用户id
    @Persisted var id = ""
    
    /// 用户id
    @Persisted var realmId = UUID().uuidString
    
    /// 用户名
    @Persisted var username = ""
    
    /// 我的关注数量
    @Persisted var following_count = 0
    
    /// 我的粉丝数量
    @Persisted var follower_count = 0
    
    /// 头像
    @Persisted var profile_pic_url = ""
    
    /// 帖子数
    @Persisted var media_count = 0
    
    /// 时间
//    @Persisted var date = Calendar.current.date(byAdding: .day, value: -2, to: Date()) ?? Date()
    @Persisted var date = Date()
    
    /// 用户的帖子
    @Persisted var posts = List<DDPostsModel>()
    
    /// 用户的stories
    @Persisted var stories = List<DDStoriesModel>()
    
    /// 用户的粉丝
    @Persisted var followers = List<DDFollowersModel>()
    
    /// 用户的关注
    @Persisted var following = List<DDFollowingModel>()
    
    /// 用户拉黑的列表
    @Persisted var blockedArr = List<DDBlockedListModel>()
    
    /// 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人
    @Persisted var secretAdmirersArr = List<DDCommonPeopleModel>()
    
    /// 取消点赞或删除评论的用户
    @Persisted var deletedCommentsLikesList = List<DDCommonPeopleModel>()
    
    /// 主页访问量
    @Persisted var dailyProfileVisitorsList = List<DDCommonPeopleModel>()
    
    /// 谁拉黑我的列表
    @Persisted var whoBlockedMeList = List<DDFollowersModel>()
    
    
    
    required override init() { }
    
    required init?(map: ObjectMapper.Map) {
        
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        username <- map["username"]
        following_count <- map["following_count"]
        follower_count <- map["follower_count"]
        profile_pic_url <- map["profile_pic_url"]
        media_count <- map["media_count"]
        date <- map["date"]
    }
    
    override class func primaryKey() -> String? {
        "realmId"
    }
}

// MARK: 用户关注/粉丝列表的model
/// 用户关注列表的model
class DDFollowingModel: Object, Mappable, DDCommonPeopleAble {
    
    @Persisted var uuid = UUID().uuidString
    
    /// id
    @Persisted var id = ""
    
    /// 头像
    @Persisted var profile_pic_url = ""
    
    /// 用户名
    @Persisted var username = ""
    
    /// full名字
    @Persisted var full_name = ""
    
    @Persisted var user_id: String = ""
    
    // 是否是粉丝
    @Persisted var _isFollowed: Bool = false
    
    var isFollowed: Bool {
        get {
            _isFollowed
        }
        set {
            let realm = try! Realm()
            try! realm.write {
                self._isFollowed = newValue
            }
        }
    }
    
    required init?(map: ObjectMapper.Map) {
        
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        profile_pic_url <- map["profile_pic_url"]
        username <- map["username"]
        full_name <- map["full_name"]
        user_id <- map["user_id"]
    }
    
    required override init() {}
    override class func primaryKey() -> String? {
        return "uuid"
    }
}

/// 用户的粉丝列表model
class DDFollowersModel: DDFollowingModel { }

// MARK: 用户的帖子model
/// 用户的帖子model
class DDPostsModel: Object, Mappable {
    
    @Persisted var uuid = UUID().uuidString
    
    /// 帖子的id
    @Persisted var id = ""
    @Persisted var pk = ""
    /// 帖子的发布时间
    @Persisted var taken_at: TimeInterval = 0
    /// 显示的图片
    @Persisted var display_uri = ""
    /// 帖子的标题
    @Persisted var caption: DDPostsCaption?
    
    /// 帖子资源的类型
    /// 1：是单图片  资源在 image_versions2 中
    /// 2：是单视频  资源在 video_versions 中
    /// 8：是多条资源（多图/多视频/图视频混） 资源在 carousel_media 中
    @Persisted var media_type = 1
    
    /// 封面图
    @Persisted var image_versions2: DDPostCandidates?
    /// 帖子内容的媒体资源
    @Persisted var carousel_media = List<DDCarouselMedia>()
    /// 帖子视频的资源（帖子只有视频才会有这个值， stories的视频有值）
    @Persisted var video_versions = List<DDPostResources>()
    /// 评论数量
    @Persisted var comment_count = 0
    /// 点赞数量
    @Persisted var like_count = 0

    /// 帖子的点赞人列表
    @Persisted var likesList = List<DDPostsLikesModel>()
    
    /// 帖子的评论人列表
    @Persisted var commentsList = List<DDPostsCommentsModel>()
    
    let owners = LinkingObjects(fromType: DDUserInfo.self, property: "posts")
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) {}
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        pk <- map["pk"]
        taken_at <- map["taken_at"]
        display_uri <- map["display_uri"]
        caption <- map["caption"]
        image_versions2 <- map["image_versions2"]
        carousel_media <- (map["carousel_media"], ListTransform<DDCarouselMedia>())
        video_versions <- (map["video_versions"], ListTransform<DDPostResources>())
        comment_count <- map["comment_count"]
        like_count <- map["like_count"]
        media_type <- map["media_type"]
    }
    
    override class func primaryKey() -> String? {
        return "uuid"
    }
}

/// 用户帖子的标题
class DDPostsCaption: Object, Mappable {
    @Persisted var uuid = UUID().uuidString
    override class func primaryKey() -> String? {
        "uuid"
    }
    /// 标题
    @Persisted var text = ""
    @Persisted var media_id = ""
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) { }
    
    func mapping(map: ObjectMapper.Map) {
        text <- map["text"]
        media_id <- map["media_id"]
    }
    
}

/// 用户帖子的图片数组
class DDPostCandidates: Object, Mappable {
    @Persisted var uuid = UUID().uuidString
    override class func primaryKey() -> String? {
        "uuid"
    }
    
    /// 图片的数组
    @Persisted var candidates = List<DDPostResources>()
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) {}
    
    func mapping(map: ObjectMapper.Map) {
        candidates <- (map["candidates"], ListTransform<DDPostResources>())
    }
}

/// 用户帖子显示的图片数组
class DDPostResources: Object, Mappable {
    @Persisted var uuid = UUID().uuidString
    
    /// 资源的url
    @Persisted var url = ""
    @Persisted var height = 0
    @Persisted var width = 0
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) { }
    
    func mapping(map: ObjectMapper.Map) {
        url <- map["url"]
        height <- map["height"]
        width <- map["width"]
    }
    override class func primaryKey() -> String? {
        "uuid"
    }
}

class DDCarouselMedia: Object, Mappable {
    @Persisted var uuid = UUID().uuidString
    
    /// 帖子内容图片
    @Persisted var image_versions2: DDPostCandidates?
    /// 视频的资源
    @Persisted var video_versions = List<DDPostResources>()
    /// 1是图片  2是视频
    @Persisted var media_type = 1
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) { }
    
    func mapping(map: ObjectMapper.Map) {
        image_versions2 <- map["image_versions2"]
        video_versions <- (map["video_versions"], ListTransform<DDPostResources>())
        media_type <- map["media_type"]
    }
    override class func primaryKey() -> String? {
        "uuid"
    }
}

// MARK: 帖子的点赞model
class DDPostsLikesModel: DDFollowingModel { }

// MARK: 帖子的评论model
class DDPostsCommentsModel: Object, Mappable {
    
    @Persisted var uuid = UUID().uuidString
    
    /// 评论的内容
    @Persisted var text = ""
    
    /// 评论人
    @Persisted var user: DDPostsCommentsPeople?
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) { }
    
    func mapping(map: ObjectMapper.Map) {
        text <- map["text"]
        user <- map["user"]
    }
    override class func primaryKey() -> String? {
        "uuid"
    }
}

/// 评论人的信息
class DDPostsCommentsPeople: DDFollowingModel { }

// MARK: 拉黑用户列表的model
class DDBlockedListModel: DDFollowingModel { }

// MARK: Stories的model
class DDStoriesModel: DDPostsModel {
    
    /// 总预览数量
    @Persisted var total_viewer_count = 0
    
    let storiesOwners = LinkingObjects(fromType: DDUserInfo.self, property: "stories")
    
    required init() {
        super.init()
    }
    
    required init?(map: ObjectMapper.Map) {
        super.init(map: map)
    }
    
    override func mapping(map: ObjectMapper.Map) {
        super.mapping(map: map)
        total_viewer_count <- map["total_viewer_count"]
    }
}

// MARK: 【原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的人员model】 / 【较高兴趣人的model】
// MARK: 主页访问量的人员
class DDCommonPeopleModel: Object, DDCommonPeopleAble {
    
    /// id
    @Persisted var id = ""
    
    /// 头像
    @Persisted var profile_pic_url = ""
    
    /// 用户名
    @Persisted var username = ""
    
    /// full名字
    @Persisted var full_name = ""
    
    @Persisted var user_id: String = ""
    
    // 是否是粉丝
    @Persisted var _isFollowed: Bool = false
    
    var isFollowed: Bool {
        get {
            _isFollowed
        }
        
        set {
            let realm = try! Realm()
            try! realm.write {
                self._isFollowed = newValue
            }
        }
    }
    
    override init() { }
    
    init(id: String, profile_pic_url: String, username: String, full_name: String) {
        self.id = id
        self.profile_pic_url = profile_pic_url
        self.username = username
        self.full_name = full_name
    }
}

// MARK: 人员信息的协议
protocol DDCommonPeopleAble: Identifiable {
    
    var user_id: String { get }
    
    var id: String { get }
    var profile_pic_url: String { get }
    var username: String { get }
    var full_name: String { get }
    var isFollowed: Bool { get set }
    
}

extension DDCommonPeopleAble {
    var combineId: String {
        username+full_name
    }
    
}
