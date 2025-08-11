//
//  TRCApiHandle.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import Moya
import RxSwift
import HandyJSON
import Alamofire

//class CustomSessionDelegate: SessionDelegate, @unchecked Sendable {
//    override func urlSession(_ session: URLSession, task: URLSessionTask, didReceive challenge: URLAuthenticationChallenge, completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
//        if let serverTrust = challenge.protectionSpace.serverTrust {
//            let credential = URLCredential(trust: serverTrust)
//            completionHandler(.useCredential, credential)
//        } else {
//            completionHandler(.cancelAuthenticationChallenge, nil)
//        }
//    }
//}

extension MoyaProvider {
    func asyncRequest(_ target: Target) async throws -> Response {
        return try await withCheckedThrowingContinuation { continuation in
            self.request(target) { result in
                switch result {
                case .success(let response):
                    continuation.resume(returning: response)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}

class DDApiTool {
    static let share = DDApiTool()
    required init() {}
    
    /// 请求头配置
    /// - Returns: dict
    func headers() -> [String: String] {
        var dic:[String: String] = [String: String]()
        dic = ["Content-Type": "application/json;charset=utf8"]
        dic["Accept"] = "application/json"
        return dic
    }
}

class DDApiHandle: PluginType {
    func willSend(_ request: any RequestType, target: any TargetType) {
        
    }
    
    func didReceive(_ result: Result<Response, MoyaError>, target: any TargetType) {
//        HideLoading()
        // 获取请求状态码
        switch result {
        case .success:
            break
        case .failure:
            break
        }
    }
    
    func prepare(_ request: URLRequest, target: any TargetType) -> URLRequest {
        var mrequest = request
        mrequest.timeoutInterval = 60
        return mrequest
    }
    
    func process(_ result: Result<Response, MoyaError>, target: any TargetType) -> Result<Response, MoyaError> {
        result
    }
    
}

// MARK: - - 对RXSwift的ObservableType进行扩展
extension ObservableType where Element == Response {
    func mapModel<T: HandyJSON>(_ type: T.Type) -> Observable<T> {
        return flatMap { response -> Observable<T> in
            return Observable.just(response.mapModel(T.self))
        }
    }
}
// MARK: - - 对Response扩展
extension Response {
    func mapModel<T: HandyJSON>(_ type: T.Type) -> T {
        let jsonString = String.init(data: data, encoding: .utf8)
        return JSONDeserializer<T>.deserializeFrom(json: jsonString) ?? T.init()
    }
}

class DisposeBagHelper {
    public static let share = DisposeBagHelper()
    public required init() {}
    public let disposeBag = DisposeBag()
}
