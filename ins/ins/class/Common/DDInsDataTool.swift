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
    func getAnalyticsData() {
        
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
    
    /// 获取用户的Posts(帖子)
    func getUserPosts() -> Observable<[DDPostsModel]> {
        return Observable<[DDPostsModel]>.create { observer in
            DDApiRequest.share.getUserPosts { response in
                observer.onNext(response)
                observer.onCompleted()
            }
            return Disposables.create()
        }
    }
    
    
    
}


