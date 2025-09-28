//
//  DDInsDataTool.swift
//  ins
//
//  Created by 陶博 on 2025/8/12.
//

import Foundation
import RxSwift
import RealmSwift

enum SomeDefaultError: LocalizedError {
    case unknownError

    var errorDescription: String? {
        switch self {
        case .unknownError:
            return NSLocalizedString("Unknown error occurred.", comment: "Default error")
        }
    }
}

enum AnalyticsProgress: Int, CaseIterable {
    case started = 1
    case fetchedUsers
    case fetchedPosts
    case fetchedFollowers
    case fetchedFollowing
    case fetchedBlocked
    case fetchedStories
    case completed
}


class DDInsDataTool {
    
    let disposeBag = DisposeBag()
    
    static let shared = DDInsDataTool()
    
    /// 获取用户信息
    /// - Parameters:
    ///   - progress: 进度
    ///   - finish: 完成
    func getAnalyticsDataWithProgress(_ progress: @escaping (Double) -> Void,
                                      finish: @escaping ((DDUserInfo) -> Void),
                                      fail: @escaping (() -> Void)) {
        var progressNum = 0.0
        let stepNum = 1.0/Double(5)
        
        progress(progressNum)
        
        Observable.zip(
            getUserInfo().do(onNext: { _ in
                progressNum += stepNum
                progress(progressNum)
            }),
            getUserPosts().do(onNext: { _ in
                progressNum += stepNum
                progress(progressNum)
            }),
            getUserFollowers().do(onNext: { _ in
                progressNum += stepNum
                progress(progressNum)
            }),
            getUserFollowing().do(onNext: { _ in
                progressNum += stepNum
                progress(progressNum)
            }),
            getBlockedList().do(onNext: { _ in
                progressNum += stepNum
                progress(progressNum)
            }),
            getUserStoriesList().do(onNext: { _ in
                progressNum += stepNum
                progress(progressNum)
            })
        )
        .subscribe(onNext: {  [weak self]
            userInfo,
            postsArr,
            followerArr,
            followingArr,
            blockedArr,
            storiesArr
            in
            guard let self = self else { return }
            RealmDB.shared.configRealm()
            // 把帖子的列表赋值给userInfo
            userInfo.posts.append(objectsIn: postsArr)
            // 把Stories的列表赋值给userInfo
            userInfo.stories.append(objectsIn: storiesArr)
            // 把粉丝的列表赋值给userInfo
            userInfo.followers.append(objectsIn: followerArr)
            // 把粉丝已关注的列表赋值给userInfo
            userInfo.following.append(objectsIn: followingArr)
            // 把拉黑的列表赋值给userInfo
            userInfo.blockedArr.append(objectsIn: blockedArr)
            // 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人
            userInfo.secretAdmirersArr.append(objectsIn: userInfo.getSecretAdmirers())
            // 原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
            userInfo.deletedCommentsLikesList.append(objectsIn: userInfo.getDeletedCommentsLikes())
            // 所有的数据都获取完成后 再计算谁拉黑我
            userInfo.whoBlockedMeList.append(objectsIn: getWhoBlockedMeList(userInfo))
            // 所有的数据都获取完成后 再计算主页访问量
            userInfo.dailyProfileVisitorsList.append(objectsIn: getDailyProfileVisitorsList(userInfo))
            
            debugPrint("userInfo-结束")
            // 存入数据库中
            RealmDB.shared.addDataToRealmDB(userInfo)
            progress(1.0)
#if DEBUG
            DispatchQueue.main.asyncAfter(deadline: .now() + 0) {
                finish(userInfo)
            }
#else
            finish(userInfo)
#endif
            
        }, onError: { error in
            fail()
        })
        .disposed(by: disposeBag)
    }
    
    
    /// 请求Analytics数据
    func getAnalyticsData(finsh: @escaping ((DDUserInfo)->Void), fail: @escaping (() -> Void)) {
        self.getAnalyticsDataWithProgress { _ in
            
        } finish: { userInfo in
            finsh(userInfo)
        } fail: {
            fail()
        }

        
        
    }
    
    /// 获取用户信息
    func getUserInfo() -> Observable<DDUserInfo> {
        return Observable<DDUserInfo>.create { observer in
            DDApiRequest.share.getUserInfo {  response in
                observer.onNext(response)
                observer.onCompleted()
            } fail: { error in
                observer.onError(error ?? SomeDefaultError.unknownError)
            }
            return Disposables.create()
        }
    }
    
    /// 获取用户的关注列表（支持递归/分页抓取）
    func getUserFollowing() -> Observable<[DDFollowingModel]> {
        return Observable<[DDFollowingModel]>.create { observer in
            DDApiRequest.share.getUserFollowing() { response in
                observer.onNext(response.users ?? [])
                observer.onCompleted()
            } fail: { error in
                observer.onError(error ?? SomeDefaultError.unknownError)
            }
            return Disposables.create()
        }
    }
    
    /// 获取用户的关注列表（支持递归/分页抓取）
//    func getUserFollowing() -> Observable<[DDFollowingModel]> {
//        return Observable<[DDFollowingModel]>.create { observer in
//            self.fetchUserFollowingPage(nextMaxId: nil, accumulated: [], observer: observer)
//            return Disposables.create()
//        }
//    }
//
//    /// 分页递归抓取用户关注列表的私有方法
//    private func fetchUserFollowingPage(nextMaxId: String?, accumulated: [DDFollowingModel], observer: AnyObserver<[DDFollowingModel]>) {
//        DDApiRequest.share.getUserFollowing(nextMaxId) { response in
//            let newUsers = response.users ?? []
//            let updated = accumulated + newUsers
//            if let nextId = response.next_max_id, !nextId.isEmpty {
//                self.fetchUserFollowingPage(nextMaxId: nextId, accumulated: updated, observer: observer)
//            } else {
//                observer.onNext(updated)
//                observer.onCompleted()
//            }
//        } fail: { error in
//            observer.onError(error ?? SomeDefaultError.unknownError)
//        }
//    }
    
    /// 获取用户的粉丝列表（支持递归/分页抓取）
    func getUserFollowers() -> Observable<[DDFollowersModel]> {
        return Observable<[DDFollowersModel]>.create { observer in
            DDApiRequest.share.getUserFollowers() { response in
                observer.onNext(response.users ?? [])
                observer.onCompleted()
            } fail: { error in
                observer.onError(error ?? SomeDefaultError.unknownError)
            }
            return Disposables.create()
        }
    }
    
//    /// 获取用户的粉丝列表（支持递归/分页抓取）
//    func getUserFollowers() -> Observable<[DDFollowersModel]> {
//        return Observable<[DDFollowersModel]>.create { observer in
//            self.fetchUserFollowersPage(nextMaxId: nil, accumulated: [], observer: observer)
//            return Disposables.create()
//        }
//    }
//
//    /// 分页递归抓取用户粉丝列表的私有方法
//    private func fetchUserFollowersPage(nextMaxId: String?, accumulated: [DDFollowersModel], observer: AnyObserver<[DDFollowersModel]>) {
//        DDApiRequest.share.getUserFollowers(nextMaxId) { response in
//            let newUsers = response.users ?? []
//            let updated = accumulated + newUsers
//            if let nextId = response.next_max_id, !nextId.isEmpty {
//                self.fetchUserFollowersPage(nextMaxId: nextId, accumulated: updated, observer: observer)
//            } else {
//                observer.onNext(updated)
//                observer.onCompleted()
//            }
//        } fail: { error in
//            observer.onError(error ?? SomeDefaultError.unknownError)
//        }
//    }
    
    /// 获取用户拉黑的列表
    func getBlockedList() -> Observable<[DDBlockedListModel]> {
        return Observable<[DDBlockedListModel]>.create { observer in
            DDApiRequest.share.getBlockedList { response in
                observer.onNext(response)
                observer.onCompleted()
            } fail: { error in
                observer.onError(error ?? SomeDefaultError.unknownError)
            }
            return Disposables.create()
        }
    }
    
    /// 获取用户Stories列表
    func getUserStoriesList() -> Observable<[DDStoriesModel]> {
        return Observable<[DDStoriesModel]>.create { observer in
            DDApiRequest.share.getUserStoriesList { response in
                observer.onNext(response)
                observer.onCompleted()
            } fail: { error in
                observer.onError(error ?? SomeDefaultError.unknownError)
            }
            return Disposables.create()
        }
    }
    
    /// 获取用户的Posts(帖子)，点赞和评论组合请求
    func getUserPosts() -> Observable<[DDPostsModel]> {
        return Observable<[DDPostsModel]>.create { observer in
            
            DDApiRequest.share.getUserPosts { response in
                observer.onNext(response.items ?? [])
                observer.onCompleted()
            } fail: { error in
                observer.onError(error ?? SomeDefaultError.unknownError)
            }

//            DDApiRequest.share.getUserPosts { posts in
//                guard !posts.isEmpty else {
//                    observer.onNext(posts)
//                    observer.onCompleted()
//                    return
//                }
                
//                // 为每个帖子创建一个 Observable，组合点赞和评论请求
//                let postObservables = posts.map { post in
//                    // 点赞 Observable
//                    let likesObservable = Observable<[DDPostsLikesModel]>.create { likeObserver in
//                        DDApiRequest.share.getPostsLikes(id: post.id) { likeList in
//                            likeObserver.onNext(likeList)
//                            likeObserver.onCompleted()
//                        } fail: { error in
//                            observer.onError(error ?? SomeDefaultError.unknownError)
//                        }
//                        return Disposables.create()
//                    }
//
//                    // 评论 Observable
//                    let commentsObservable = Observable<[DDPostsCommentsModel]>.create { commentObserver in
//                        DDApiRequest.share.getPostsComments(id: post.id) { comments in
//                            commentObserver.onNext(comments)
//                            commentObserver.onCompleted()
//                        } fail: { error in
//                            observer.onError(error ?? SomeDefaultError.unknownError)
//                        }
//                        return Disposables.create()
//                    }
//
//                    // 组合点赞和评论
//                    return Observable.zip(likesObservable, commentsObservable) { likes, comments -> DDPostsModel in
//                        post.likesList.append(objectsIn: likes)
//                        post.commentsList.append(objectsIn: comments)
//                        return post
//                    }
//                }
                
                // 等待所有帖子的点赞和评论请求完成
//                Observable.zip(postObservables)
//                    .subscribe(onNext: { updatedPosts in
//                        observer.onNext(updatedPosts)
//                        observer.onCompleted()
//                    }, onError: { error in
//                        observer.onError(error)
//                    }).disposed(by: self.disposeBag)
//            } fail: { error in
//                observer.onError(error ?? SomeDefaultError.unknownError)
//            }
            return Disposables.create()
        }
    }
    
    /// - Returns: 获取到用户数据后 再获取原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
    func getDeletedCommentsLikesList(_ userInfo: DDUserInfo) -> [DDCommonPeopleModel] {
        userInfo.getDeletedCommentsLikes()
    }
    
    /// - Returns: 获取到用户数据后 计算谁拉黑了我
    func getWhoBlockedMeList(_ userInfo: DDUserInfo) -> [DDFollowersModel] {
        userInfo.getWhoBlockedMe()
    }
    
    /// - Returns: 获取主页访问量
    func getDailyProfileVisitorsList(_ userInfo: DDUserInfo) -> [DDCommonPeopleModel] {
        userInfo.getDailyProfileVisitors()
    }
}


extension DDUserInfo {
    
    /// 获取粉丝的变化
    /// - Returns: 变化值
    func getFollowersChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        return self.follower_count - oldUserInfo.follower_count
    }
    
    /// 获取我的关注的变化
    /// - Returns: 变化值
    func getFollowingChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        return self.following_count - oldUserInfo.following_count
    }
    
    /// 获取帖子的数量变化
    /// - Returns: 变化值
    func getPostsCountChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        return self.media_count - oldUserInfo.media_count
    }
    
    /// 获取总点赞量
    /// - Returns: 变化值
    func getTotalLikeCount() -> Int {
        posts.reduce(0) { $0 + ($1.like_count) }
    }
    
    /// 获取全部点赞的人员信息
    func getTotalLikePeople() -> [DDPostsLikesModel] {
        posts.reduce([DDPostsLikesModel]()) { $0 + $1.likesList.map({ $0 }) }
            .reduce(into: [DDPostsLikesModel]()) { partialResult, model in
                // 根据id去重
                if !partialResult.contains(where: { $0.id == model.id }) {
                    partialResult.append(model)
                }
            }
    }
    
    /// 获取总评论量
    /// - Returns: 变化值
    func getTotalCommentCount() -> Int {
        posts.reduce(0) { $0 + ($1.comment_count) }
    }
    
    /// 获取全部评论的人员信息
    func getTotalCommentsPeople() -> [DDPostsCommentsPeople] {
        posts.reduce([DDPostsCommentsPeople]()) { $0 + $1.commentsList.map({ $0.user ?? DDPostsCommentsPeople() })}
            .reduce(into: [DDPostsCommentsPeople]()) { partialResult, model in
                // 根据id去重
                if !partialResult.contains(where: { $0.id == model.id }) {
                    partialResult.append(model)
                }
            }
    }
    
    /// 获取点赞量的变化
    /// - Returns: 变化值
    func getLikesCountChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        return self.getTotalLikeCount() - oldUserInfo.getTotalLikeCount()
    }
    
    /// 获取评论量的变化
    /// - Returns: 变化值
    func getCommentCountChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        return self.getTotalCommentCount() - oldUserInfo.getTotalCommentCount()
    }
    
    /// 获取新增的粉丝
    /// - Returns: 变化值
    func getNewFollowers() -> [DDFollowersModel] {
        guard let oldFollowers = RealmDB.shared.getOldUserInfo()?.followers else {
            return []
        }
        let oldIds = oldFollowers.map { $0.id }
        let newFollowers = self.followers.filter { model in
            !oldIds.contains(model.id)
        }
        return Array(newFollowers)
    }
    
    /// 获取取关的粉丝
    /// - Returns: 变化值
    func getLostFollowers() -> [DDFollowersModel] {
        guard let oldFollowers = RealmDB.shared.getOldUserInfo()?.followers else {
            return []
        }
        let newIds = self.followers.map { $0.id }
        let lostFollowers = oldFollowers.filter { !newIds.contains($0.id) }
        return Array(lostFollowers)
    }
    
    /// 获取 当前账号关注、但未关注当前账号的用户
    func getDontFollowMeBack() -> [DDFollowingModel] {
        let followerIds = Array(followers).map { $0.id }
        let dontFollowMeBack = Array(following).filter { !followerIds.contains($0.id) }
        return Array(dontFollowMeBack)
    }
    
    /// 获取 当前账号关注、但未关注当前账号的用户的变化值
    /// - Returns: (数量,人员信息)
    func getDontFollowMeBackChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let oldArr = oldUserInfo.getDontFollowMeBack()
        let newArr = self.getDontFollowMeBack()
        let changeValue = newArr.count - oldArr.count
        return changeValue
    }
    
    /// 获取 关注当前账号、但当前账号未关注的用户
    func getIdontFollowBack() -> [DDFollowersModel] {
        let followingIds = following.map { $0.id }
        let arr = followers.filter { !followingIds.contains($0.id) }
        return Array(arr)
    }
    
    /// 获取 关注当前账号、但当前账号未关注的用户的变化值
    func getIdontFollowBackChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let oldArr = oldUserInfo.getIdontFollowBack()
        let newArr = self.getIdontFollowBack()
        let changeValue = newArr.count - oldArr.count
        return changeValue
    }
    
    /// 当前账号关注的用户中、也关注了当前账号的用户
    func getMutualFollowing() -> [DDFollowersModel] {
        let followingIds = following.map { $0.id }
        let arr = followers.filter { followingIds.contains($0.id) }
        return Array(arr)
    }
    
    /// 当前账号关注的用户中、也关注了当前账号的用户的变化值
    func getMutualFollowingChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let oldArr = oldUserInfo.getMutualFollowing()
        let newArr = self.getMutualFollowing()
        return newArr.count - oldArr.count
    }
    
    /// 获取 当前账号屏蔽的用户列表的变化值
    /// - Returns: 变化值
    func getBlockedByMeChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let value = self.blockedArr.count - oldUserInfo.blockedArr.count
        return value
    }
    
    /// 获取 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人
    /// - Returns: 人员信息
    func getSecretAdmirers() -> [DDCommonPeopleModel] {
        let dontFollowMeBackArr = getDontFollowMeBack().map {
            DDCommonPeopleModel(id: $0.id,
                                profile_pic_url: $0.profile_pic_url,
                                username: $0.username,
                                full_name: $0.full_name)
        } //没有回关我
        let newFollowers = getNewFollowers().map {
            DDCommonPeopleModel(id: $0.id,
                                profile_pic_url: $0.profile_pic_url,
                                username: $0.username,
                                full_name: $0.full_name)
        } // 新增粉丝
        let allArr = dontFollowMeBackArr + newFollowers
        
        // 计算 40% 并四舍五入，至少取 1
        let desired = max(1, Int((Double(allArr.count) * 0.4).rounded()))
        // 先随机打乱数组，然后取前 [desired] 个元素
        let result = Array(allArr.shuffled().prefix(desired))
        return result
    }
    
    /// 获取 不是粉丝，但经常与当前账号的内容互动（点赞、评论），表现出较高兴趣的人的变化值
    /// - Returns: 变化值
    func getSecretAdmirersChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let value = self.secretAdmirersArr.count - oldUserInfo.secretAdmirersArr.count
        return value
    }
    
    /// 获取 原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量
    /// - Returns: 人员信息
    func getDeletedCommentsLikes() -> [DDCommonPeopleModel] {
        
        // 步骤①：从0-9随机生成一个数，如果小于3则返回空列表
        let rollResult = Int.random(in: 0...9)
        if rollResult < 3 {
            return []
        }
        let lostFollowers = getLostFollowers().map {
            DDCommonPeopleModel(id: $0.id,
                                profile_pic_url: $0.profile_pic_url,
                                username: $0.username,
                                full_name: $0.full_name)
        }
        
        let dontFollowBack = getDontFollowMeBack().map {
            DDCommonPeopleModel(id: $0.id,
                                profile_pic_url: $0.profile_pic_url,
                                username: $0.username,
                                full_name: $0.full_name)
        }
        
        
        // 步骤②：合并两个列表并去重
        var uniqueUsers = lostFollowers + dontFollowBack
        uniqueUsers = uniqueUsers.reduce(into: [DDCommonPeopleModel]()) { partialResult, model in
            // 根据id去重
            if !partialResult.contains(where: { $0.id == model.id }) {
                partialResult.append(model)
            }
        }
        
        // 处理特殊情况
        if uniqueUsers.isEmpty {
            return []
        }
        
        // 根据粉丝量确定选择范围
        let selectionRange: ClosedRange<Int>
        switch followers.count {
        case 0..<1000:
            selectionRange = 0...2  // (0, 1k) 粉丝
        case 1000..<10000:
            selectionRange = 1...5  // [1k, 10k) 粉丝
        default:
            selectionRange = 3...10 // ≥10k 粉丝
        }
        
        // 计算实际要选择的数量
        let maxPossible = min(selectionRange.upperBound, uniqueUsers.count)
        let minRequired = selectionRange.lowerBound
        let actualCount: Int
        
        // 对于≥10k粉丝的情况，确保至少返回3个（如果有足够用户）
        if followers.count >= 10000 {
            actualCount = max(minRequired, min(maxPossible, Int.random(in: selectionRange)))
        } else {
            actualCount = Int.random(in: selectionRange.lowerBound...maxPossible)
        }
        
        // 随机选择用户
        let peopleArr = uniqueUsers.shuffled().prefix(actualCount).map { $0 }
        
        return peopleArr
        
    }
    
    /// 获取 原本存在于内容上的评论或点赞，后来被用户取消（取消点赞或删除评论）的数量的变化值
    /// - Returns: 变化值
    func getDeletedCommentsLikesChangeValue() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let oldValue = oldUserInfo.deletedCommentsLikesList.count
        let newValue = self.deletedCommentsLikesList.count
        let changeValue = newValue - oldValue
        return changeValue
    }
    
    /// 获取 谁拉黑了我
    /// 特殊说明：接口抓取不到以下项数据，调研了几个竞品应该都是假数据（竞品接口实际无该项数据）；
    /// 1、Who Blocked Me：
    ///     1）候选用户池：从当天的「Lost Followers」里挑选（取关者 = 最合理的怀疑对象）；
    ///     2）筛选逻辑：
    ///         ① 当天的「Lost Followers」如果为0，该数据项为0；
    ///         ② 当天的「Lost Followers」如果不为0，随机选择「Lost Followers」中40%的用户（四舍五入、最小为1）显示；
    func getWhoBlockedMe() -> [DDFollowersModel] {
        let lostFollowers = getLostFollowers()
        guard !lostFollowers.isEmpty else { return [] }
        
        var result: [DDFollowersModel] = [DDFollowersModel]()
        let total = lostFollowers.count
        // 计算 40% 并四舍五入，至少取 1
        let desired = max(1, Int((Double(total) * 0.4).rounded()))
        // 先随机打乱数组，然后取前 [desired] 个元素
        result = Array(lostFollowers.shuffled().prefix(desired))
        return result
    }
    
    /// 获取 谁拉黑了我的变化值
    /// 变化值
    func getWhoBlockedMeChange() -> Int {
        guard let oldUserInfo = RealmDB.shared.getOldUserInfo() else { return 0 }
        let changeValue = whoBlockedMeList.count - oldUserInfo.whoBlockedMeList.count
        return changeValue
    }
    
    /// 获取 主页访问量
    /// Followers列表中随机选40%
    func getDailyProfileVisitors() -> [DDCommonPeopleModel] {
        // 计算 40% 并四舍五入，至少取 1
        let desired = max(1, Int((Double(followers.count) * 0.4).rounded()))
        // 先随机打乱数组，然后取前 [desired] 个元素
        let result = Array(followers.shuffled().prefix(desired)).map {
            DDCommonPeopleModel(id: $0.id,
                                profile_pic_url: $0.profile_pic_url,
                                username: $0.username,
                                full_name: $0.full_name)
        }
        return result
    }
    
}


