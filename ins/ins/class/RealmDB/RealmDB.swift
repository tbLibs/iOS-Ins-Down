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
    
    /// 添加一条数据到数据库
    /// - Parameter model: 当前数据
    public func addDataToRealmDB(_ model: Object) {
        let realm = try! Realm()
        try! realm.write {
            realm.add(model, update: .all)
        }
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
    @Persisted var date = Date()
    
    /// 用户的帖子
    @Persisted var posts = List<DDPostsModel>()
    
    /// 用户的粉丝
    @Persisted var followers = List<DDFollowersModel>()
    
    /// 用户的关注
    @Persisted var following = List<DDFollowingModel>()
    
    required override init() {
        
    }
    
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
class DDFollowingModel: Object, Mappable {
    
    /// id
    @Persisted var id = ""
    
    /// 头像
    @Persisted var profile_pic_url = ""
    
    /// 用户名
    @Persisted var username = ""
    
    required init?(map: ObjectMapper.Map) {
        
    }
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        profile_pic_url <- map["profile_pic_url"]
        username <- map["username"]
    }
    
    required override init() {}
}

/// 用户的粉丝列表model
class DDFollowersModel: DDFollowingModel {
    
    /// 是否互关
    @Persisted var isMutualFollow = false
    
    override func mapping(map: ObjectMapper.Map) {
        super.mapping(map: map)
        isMutualFollow <- map["isMutualFollow"]
    }
}

// MARK: 用户的帖子model
/// 用户的帖子model
class DDPostsModel: Object, Mappable {
    
    /// 帖子的id
    @Persisted var id = ""
    @Persisted var pk = ""
    /// 显示的图片
    @Persisted var display_uri = ""
    /// 帖子的标题
    @Persisted var caption: DDPostsCaption?
    /// 封面图
    @Persisted var image_versions2: DDPostCandidates?
    /// 帖子内容的媒体资源
    @Persisted var carousel_media = List<DDCarouselMedia>()
    /// 帖子视频的资源（只有视频）
    @Persisted var video_versions = List<DDPostResources>()
    /// 评论数量
    @Persisted var comment_count = 0
    /// 点赞数量
    @Persisted var like_count = 0
    
    let owners = LinkingObjects(fromType: DDUserInfo.self, property: "posts")
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) {}
    
    func mapping(map: ObjectMapper.Map) {
        id <- map["id"]
        pk <- map["pk"]
        display_uri <- map["display_uri"]
        caption <- map["caption"]
        image_versions2 <- map["image_versions2"]
        carousel_media <- (map["carousel_media"], ListTransform<DDCarouselMedia>())
        video_versions <- (map["video_versions"], ListTransform<DDPostResources>())
        comment_count <- map["comment_count"]
    }
    
    override class func primaryKey() -> String? {
        return "id"
    }
}

/// 用户帖子的标题
class DDPostsCaption: Object, Mappable {
    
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
}

class DDCarouselMedia: Object, Mappable {
    
    /// 帖子内容图片
    @Persisted var image_versions2: DDPostCandidates?
    /// 视频的资源
    @Persisted var video_versions: DDPostResources?
    /// 1是图片  2是视频
    @Persisted var media_type = 1
    
    required override init() {}
    
    required init?(map: ObjectMapper.Map) { }
    
    func mapping(map: ObjectMapper.Map) {
        image_versions2 <- map["image_versions2"]
        video_versions <- map["video_versions"]
    }
}



