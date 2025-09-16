//
//  TRCVizioRequest.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/4/23.
//

import Foundation
import RxSwift

extension DDApiRequest {
    
    /// 获取用户信息
    func getUserInfo(success: @escaping RequestSuccessCallBack<DDUserInfo>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getUserInfo)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDUserInfo>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.user ?? DDUserInfo())
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    
    /// 获取用户的关注列表
    func getUserFollowing(_ max_id: String? = nil, success: @escaping RequestSuccessCallBack<DDCommonUserResponse<DDFollowingModel>>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getUserFollowing(max_id: max_id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDFollowingModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
//                    success(resp.users ?? [])
                    success(resp)
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    /// 获取用户的粉丝列表
    func getUserFollowers(_ max_id: String? = nil, success: @escaping RequestSuccessCallBack<DDCommonUserResponse<DDFollowersModel>>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getUserFollowers(max_id: max_id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDFollowersModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp)
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    /// 获取用户的Posts
    func getUserPosts(_ max_id: String? = nil, success: @escaping RequestSuccessCallBack<DDCommonUserResponse<DDPostsModel>>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getUserPosts(max_id: max_id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDPostsModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp)
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    /// 获取用户的Stories列表
    /// - Parameter id: 帖子id
    func getUserStoriesList(success: @escaping RequestSuccessCallBack<[DDStoriesModel]>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getUserStories)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDStoriesModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.items ?? [])
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    /// 获取帖子的点赞列表
    /// - Parameter id: 帖子id
    func getPostsLikes(id: String, success: @escaping RequestSuccessCallBack<[DDPostsLikesModel]>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getPostsLikeList(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDPostsLikesModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.users ?? [])
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
        
            
    }
    
    /// 获取帖子的评论列表
    /// - Parameter id: 帖子id
    func getPostsComments(id: String, success: @escaping RequestSuccessCallBack<[DDPostsCommentsModel]>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getPostsCommentsList(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDPostsCommentsModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.comments ?? [])
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
        
    }
    
    /// 获取拉黑的用户列表
    func getBlockedList(success: @escaping RequestSuccessCallBack<[DDBlockedListModel]>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.getBlockedList)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDBlockedListModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.blocked_list ?? [])
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    
    /// 关注用户
    /// - Parameters:
    ///   - id: 用户id
    func followUser(id: String, success: @escaping RequestSuccessCallBack<Bool>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.followUser(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDBlockedListModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.isSuccess)
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    /// 取消关注用户
    /// - Parameters:
    ///   - id: 用户id
    func unFollowUser(id: String, success: @escaping RequestSuccessCallBack<Bool>, fail: @escaping RequestFailCallBack) {
        ApiRequest.rx
            .request(.unFollowUser(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDBlockedListModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.isSuccess)
                } else {
                    fail(nil)
                }
            }, onError: { error in
                fail(error)
            })
            .disposed(by: disposeBag)
    }
    
    
}
