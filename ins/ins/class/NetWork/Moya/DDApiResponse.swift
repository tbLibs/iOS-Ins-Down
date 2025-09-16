//
//  TRCApiResponse.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import RealmSwift
import ObjectMapper

class DDApiResponse: Mappable {
    required init?(map: ObjectMapper.Map) {
        
    }
    
    func mapping(map: ObjectMapper.Map) {
        status <- map["status"]
    }
    
    required init() {}
    
    var status = ""
    
    lazy var isSuccess: Bool = {
        status == "ok"
    }()
    
}

class DDCommonUserResponse<T: Mappable>: DDApiResponse {
    
    /// 用户信息
    var user: T?
    
    /// 关注和粉丝列表
    var users: [T]?
    
    /// posts列表
    var items: [T]?
    
    /// 评论的列表
    var comments: [T]?
    
    /// 拉黑用户的列表
    var blocked_list: [T]?
    
    /// 是否还有更多
    var has_more: Bool?
    
    /// 粉丝列表的max_id
    var next_max_id: String?
    
    
    override func mapping(map: ObjectMapper.Map) {
        super.mapping(map: map)
        user  <- map["user"]
        users <- map["users"]
        items <- map["items"]
        comments <- map["comments"]
        blocked_list <- map["blocked_list"]
        next_max_id <- map["next_max_id"]
    }
}




