//
//  DDInsDataTool.swift
//  ins
//
//  Created by 陶博 on 2025/8/12.
//

import Foundation
import RxSwift
import RealmSwift

class DDInsDataTool {
    
    let disposeBag = DisposeBag()
    
    static let shared = DDInsDataTool()
    
    /// 请求Analytics数据
    func getAnalyticsData(finsh: ((DDUserInfo)->Void)?) {
        
        Observable.zip(getUserInfo(), getUserPosts(), getUserFollowers(), getUserFollowing()).subscribe { userInfo, postsArr, followerArr, followingArr in
            RealmDB.shared.configRealm()
            // 把帖子的列表赋值给userInfo
            userInfo.posts.append(objectsIn: postsArr)
            // 把粉丝的列表赋值给userInfo
            userInfo.followers.append(objectsIn: followerArr)
            // 把粉丝已关注的列表赋值给userInfo
            userInfo.following.append(objectsIn: followingArr)
            debugPrint(userInfo)
            debugPrint(postsArr)
            debugPrint("结束")
            RealmDB.shared.addDataToRealmDB(userInfo)
            finsh?(userInfo)
        }.disposed(by: disposeBag)
        
        
    }
    
    /// 获取用户信息
    func getUserInfo() -> Observable<DDUserInfo> {
        return Observable<DDUserInfo>.create { observer in
            DDApiRequest.share.getUserInfo {  response in
                observer.onNext(response)
                observer.onCompleted()
            }
            return Disposables.create()
        }
    }
    
    
    /// 获取用户的关注列表
    func getUserFollowing() -> Observable<[DDFollowingModel]> {
        return Observable<[DDFollowingModel]>.create { observer in
            DDApiRequest.share.getUserFollowing { response in
                observer.onNext(response)
                observer.onCompleted()
            }
            return Disposables.create()
        }
    }
    
    /// 获取用户的粉丝列表
    func getUserFollowers() -> Observable<[DDFollowersModel]> {
        return Observable<[DDFollowersModel]>.create { observer in
            DDApiRequest.share.getUserFollowers { response in
                observer.onNext(response)
                observer.onCompleted()
            }
            return Disposables.create()
        }
    }
    
    /// 获取用户的Posts(帖子)，点赞和评论组合请求
    func getUserPosts() -> Observable<[DDPostsModel]> {
        return Observable<[DDPostsModel]>.create { observer in
            DDApiRequest.share.getUserPosts { posts in
                guard !posts.isEmpty else {
                    observer.onNext(posts)
                    observer.onCompleted()
                    return
                }
                
                // 为每个帖子创建一个 Observable，组合点赞和评论请求
                let postObservables = posts.map { post in
                    // 点赞 Observable
                    let likesObservable = Observable<[DDPostsLikesModel]>.create { likeObserver in
                        DDApiRequest.share.getPostsLikes(id: post.id) { likeList in
                            likeObserver.onNext(likeList)
                            likeObserver.onCompleted()
                        }
                        return Disposables.create()
                    }
                    
                    // 评论 Observable
                    let commentsObservable = Observable<[DDPostsCommentsModel]>.create { commentObserver in
                        DDApiRequest.share.getPostsComments(id: post.id) { comments in
                            commentObserver.onNext(comments)
                            commentObserver.onCompleted()
                        }
                        return Disposables.create()
                    }
                    
                    // 组合点赞和评论
                    return Observable.zip(likesObservable, commentsObservable) { likes, comments -> DDPostsModel in
                        post.likesList.append(objectsIn: likes)
                        post.commentsList.append(objectsIn: comments)
                        return post
                    }
                }
                
                // 等待所有帖子的点赞和评论请求完成
                Observable.zip(postObservables)
                    .subscribe(onNext: { updatedPosts in
                        observer.onNext(updatedPosts)
                        observer.onCompleted()
                    }).disposed(by: self.disposeBag)
            }
            return Disposables.create()
        }
    }
    
    
}


extension DDUserInfo {
    
    /// 获取粉丝的变化
    /// - Returns: 变化值
    func getFollowersChange() -> Int {
        let oldUserInfo = RealmDB.shared.getOldUserInfo()
        var changeNum = 0
        if let oldUserInfo {
            changeNum = self.follower_count - oldUserInfo.follower_count
        }
        return changeNum
    }
    
    /// 获取我的关注的变化
    /// - Returns: 变化值
    func getFollowingChange() -> Int {
        let oldUserInfo = RealmDB.shared.getOldUserInfo()
        var changeNum = 0
        if let oldUserInfo {
            changeNum = self.following_count - oldUserInfo.following_count
        }
        return changeNum
    }
    
    /// 获取帖子的数量变化
    /// - Returns: 变化值
    func getPostsCountChange() -> Int {
        let oldUserInfo = RealmDB.shared.getOldUserInfo()
        var changeNum = 0
        if let oldUserInfo {
            changeNum = self.media_count - oldUserInfo.media_count
        }
        return changeNum
    }
    
    /// 获取总点赞量
    /// - Returns: 变化值
    func getTotalLikeCount() -> Int {
        posts.reduce(0) { $0 + ($1.like_count) }
    }
    
    /// 获取总评论量
    /// - Returns: 变化值
    func getTotalCommentCount() -> Int {
        posts.reduce(0) { $0 + ($1.comment_count) }
    }
    
    /// 获取点赞量的变化
    /// - Returns: 变化值
    func getLikesCountChange() -> Int {
        let oldUserInfo = RealmDB.shared.getOldUserInfo()
        var changeNum = 0
        if let oldUserInfo {
            let newNum = self.getTotalLikeCount()
            let oldNum = oldUserInfo.getTotalLikeCount()
            changeNum = newNum - oldNum
        }
        return changeNum
    }
    
    /// 获取评论量的变化
    /// - Returns: 变化值
    func getCommentCountChange() -> Int {
        let oldUserInfo = RealmDB.shared.getOldUserInfo()
        var changeNum = 0
        if let oldUserInfo {
            let newNum = self.getTotalCommentCount()
            let oldNum = oldUserInfo.getTotalCommentCount()
            changeNum = newNum - oldNum
        }
        return changeNum
    }
    
    
    
    
}


