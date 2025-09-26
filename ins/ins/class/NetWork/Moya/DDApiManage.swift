//
//  TRCApiManage.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import RxSwift
import RxCocoa
import Moya
import Alamofire



#if DEBUG
// mock数据的handle
//var ApiRequest = MoyaProvider<ApiType>(stubClosure: MoyaProvider.immediatelyStub, plugins: [DDApiHandle()])
// 走网络的handle
var ApiRequest = MoyaProvider<ApiType>(plugins: [DDApiHandle()])
#else
// 走网络的handle
var ApiRequest = MoyaProvider<ApiType>(plugins: [DDApiHandle()])
#endif


enum ApiType {
    /// 通过用户id查询用户详情
    case getUserInfo
    /// 获取用户的关注列表
    case getUserFollowing(max_id: String?)
    /// 获取用户的粉丝列表
    case getUserFollowers(max_id: String?)
    /// 获取用户的帖子列表
    case getUserPosts(max_id: String?)
    /// 获取用户的Stories
    case getUserStories
    /// 获取帖子的点赞列表（id:帖子id）
    case getPostsLikeList(id: String)
    /// 获取帖子的评论列表（id:帖子id）
    case getPostsCommentsList(id: String)
    /// 获取拉黑用户的列表
    case getBlockedList
    /// 关注用户
    case followUser(id: String)
    /// 取消关注用户
    case unFollowUser(id: String)
}

extension ApiType: TargetType {
    
    
    var baseURL: URL {
        switch self {
        case .getPostsCommentsList:
            URL(string: "https://www.instagram.com")!
        default:
            DDApiTool.share.baseUrl
        }
        
    }
    
    var path: String {
        let userId = DDApiTool.share.userId
        
        switch self {
        case .getUserInfo:
            return "/api/v1/users/\(userId)/info/"
        case .getUserFollowing:
            return "/api/v1/friendships/\(userId)/following/"
        case .getUserFollowers:
            return "/api/v1/friendships/\(userId)/followers/"
        case .getUserPosts:
            return "/api/v1/feed/user/\(userId)/"
        case .getPostsLikeList(let id):
            return "/api/v1/media/\(id)/likers/"
        case .getPostsCommentsList(let id):
            return "/api/v1/media/\(id)/comments/"
        case .getBlockedList:
            return "/api/v1/users/blocked_list/"
        case .followUser(let id):
            return "/api/v1/friendships/create/\(id)/"
        case .unFollowUser(id: let id):
            return "/api/v1/friendships/destroy/\(id)/"
        case .getUserStories:
            return "/api/v1/feed/user/\(userId)/reel_media"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .getUserInfo, .getUserFollowing, .getUserFollowers, .getUserPosts, .getPostsLikeList, .getPostsCommentsList, .getBlockedList, .getUserStories:
                .get
        case .followUser, .unFollowUser:
                .post
        }
    }
    
    var task: Moya.Task {
        var parmerDic = [String: Any]()
        let encoding: ParameterEncoding
        switch self.method {
        case .post, .put:
            encoding = JSONEncoding.default
        default:
            encoding = URLEncoding.default
        }
        
        switch self {
        case .getUserInfo, .getPostsLikeList, .getBlockedList, .followUser, .unFollowUser, .getUserStories:
            return .requestPlain
        case .getUserFollowing(let max_id):
            parmerDic["count"] = 25
            if let max_id {
                parmerDic["max_id"] = max_id
            }
        case .getUserFollowers(let max_id):
            parmerDic["count"] = 25
            parmerDic["search_surface"] = "follow_list_page"
            if let max_id {
                parmerDic["max_id"] = max_id
            }
        case .getUserPosts(let max_id):
            parmerDic["count"] = 12
            if let max_id {
                parmerDic["max_id"] = max_id
            }
        case .getPostsCommentsList:
            parmerDic["can_support_threading"] = true
        }
        return .requestParameters(parameters: parmerDic, encoding: encoding)
        
    }
    
    var headers: [String : String]? {
        return DDApiTool.share.headers()
    }
    
    var sampleData: Data {
        var mockData = Data()
        
        switch self {
        case .getUserInfo:
            mockData = loadLocalJSON("getUserInfo")?.data(using: .utf8) ?? Data()
        case .getUserPosts:
            mockData = loadLocalJSON("getUserPosts")?.data(using: .utf8) ?? Data()
        case .getUserFollowers:
            mockData = loadLocalJSON("getUserfollowers")?.data(using: .utf8) ?? Data()
        case .getUserFollowing:
            mockData = loadLocalJSON("getUserfollowing")?.data(using: .utf8) ?? Data()
        case .getPostsLikeList:
            mockData = loadLocalJSON("getLikes")?.data(using: .utf8) ?? Data()
        case .getPostsCommentsList:
            mockData = loadLocalJSON("getPostsComments")?.data(using: .utf8) ?? Data()
        case .getBlockedList:
            mockData = loadLocalJSON("getBlockedList")?.data(using: .utf8) ?? Data()
        case .followUser:
            mockData = loadLocalJSON("follow")?.data(using: .utf8) ?? Data()
        case .unFollowUser:
            mockData = loadLocalJSON("unFollow")?.data(using: .utf8) ?? Data()
        case .getUserStories:
            mockData = loadLocalJSON("getUserStories")?.data(using: .utf8) ?? Data()
        }
        return mockData
    }
    
    
    /// 读取本地json文件
    func loadLocalJSON(_ jsonName: String) -> String? {
        guard let path = Bundle.main.path(forResource: jsonName, ofType: "json"),
              let data = try? Data(contentsOf: URL(fileURLWithPath: path)),
              let jsonString = String(data: data, encoding: .utf8) else {
            return nil
        }
        return jsonString
    }
    
}
