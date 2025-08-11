//
//  TRCApiRequest.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import Moya
import RxSwift

// MARK: - - common模块的请求
class DDApiRequest {
    typealias RequestSuccessCallBack<T> = (_ response: T) -> Void
    typealias RequestFailCallBack = (_ response: Error?) -> Void
    static let share = DDApiRequest()
    required init() { }
    let disposeBag = DisposeBagHelper.share.disposeBag
}
