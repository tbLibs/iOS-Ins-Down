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
    func getUserInfo(success: @escaping RequestSuccessCallBack<DDUserInfo>) {
        ApiRequest.rx
            .request(.getUserInfo)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDUserInfo>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.user ?? DDUserInfo())
                } else {
//                    DDRoute.shared.toLogin()
                }
            }).disposed(by: disposeBag)
    }
    
    
    /// 获取用户的关注列表
    func getUserFollowing(success: @escaping RequestSuccessCallBack<[DDFollowingModel]>) {
        ApiRequest.rx
            .request(.getUserFollowing)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDFollowingModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.users ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }).disposed(by: disposeBag)
    }
    
    /// 获取用户的粉丝列表
    func getUserFollowers(success: @escaping RequestSuccessCallBack<[DDFollowersModel]>) {
        ApiRequest.rx
            .request(.getUserFollowers)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDFollowersModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.users ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }).disposed(by: disposeBag)
    }
    
    /// 获取用户的Posts
    func getUserPosts(success: @escaping RequestSuccessCallBack<[DDPostsModel]>) {
        ApiRequest.rx
            .request(.getUserPosts)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDPostsModel>.self)
            .subscribe(onNext: { resp in
                if resp.isSuccess {
                    success(resp.items ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }).disposed(by: disposeBag)
    }
    
    /// 获取用户的Stories列表
    /// - Parameter id: 帖子id
    func getUserStoriesList(success: @escaping RequestSuccessCallBack<[DDStoriesModel]>) {
        ApiRequest.rx
            .request(.getUserStories)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDStoriesModel>.self)
            .subscribe { resp in
                if resp.isSuccess {
                    success(resp.items ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }.disposed(by: disposeBag)
    }
    
    /// 获取帖子的点赞列表
    /// - Parameter id: 帖子id
    func getPostsLikes(id: String, success: @escaping RequestSuccessCallBack<[DDPostsLikesModel]>) {
        ApiRequest.rx
            .request(.getPostsLikeList(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDPostsLikesModel>.self)
            .subscribe { resp in
                if resp.isSuccess {
                    success(resp.users ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }.disposed(by: disposeBag)
    }
    
    /// 获取帖子的评论列表
    /// - Parameter id: 帖子id
    func getPostsComments(id: String, success: @escaping RequestSuccessCallBack<[DDPostsCommentsModel]>) {
        ApiRequest.rx
            .request(.getPostsCommentsList(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDPostsCommentsModel>.self)
            .subscribe { resp in
                if resp.isSuccess {
                    success(resp.comments ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }.disposed(by: disposeBag)
    }
    
    /// 获取拉黑的用户列表
    func getBlockedList(success: @escaping RequestSuccessCallBack<[DDBlockedListModel]>) {
        ApiRequest.rx
            .request(.getBlockedList)
            .asObservable()
            .mapObject(DDCommonUserResponse<DDBlockedListModel>.self)
            .subscribe { resp in
                if resp.isSuccess {
                    success(resp.blocked_list ?? [])
                } else {
//                    DDRoute.shared.toLogin()
                }
            }.disposed(by: disposeBag)
    }
    
    
    /// 关注用户
    /// - Parameters:
    ///   - id: 用户id
    func followUser(id: String, success: @escaping RequestSuccessCallBack<Bool>) {
        ApiRequest.rx
            .request(.followUser(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDBlockedListModel>.self)
            .subscribe { resp in
                success(resp.isSuccess)
            }
            .disposed(by: disposeBag)
    }
    
    /// 取消关注用户
    /// - Parameters:
    ///   - id: 用户id
    func unFollowUser(id: String, success: @escaping RequestSuccessCallBack<Bool>) {
        ApiRequest.rx
            .request(.unFollowUser(id: id))
            .asObservable()
            .mapObject(DDCommonUserResponse<DDBlockedListModel>.self)
            .subscribe { resp in
                success(resp.isSuccess)
            }
            .disposed(by: disposeBag)
    }
    
    
}
