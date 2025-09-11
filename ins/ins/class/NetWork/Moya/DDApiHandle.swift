//
//  TRCApiHandle.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import Moya
import RxSwift
import Alamofire
import Toast
import TBBasicLib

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
        dic["x-ig-app-id"] = "936619743392459"
        dic["Cookie"] = getCookie()
        dic["User-Agent"] = "Instagram 321.0.0.13.117 (iPhone14,5; iOS 16_6; en_US; scale=3.00; 1170x2532; 461478123)"
        return dic
    }
    
    /// 获取Cookie
    func getCookie() -> String {
        let stor = HTTPCookieStorage.shared
        guard let cookies = stor.cookies else { return "" }
        // 过滤出APP端需要的Cookie
        let arr = cookies.filter {
            $0.name == "ig_did" ||
            $0.name == "mid" ||
            $0.name == "ds_user_id" ||
            $0.name == "csrftoken" ||
            $0.name == "sessionid"
        }
        // 拼接Cookies字符串
        let cookieString = arr.map { "\($0.name)=\($0.value)" }.joined(separator: "; ")
        return cookieString
    }
    
    /// 获取用户的id
    var userId: String {
        let stor = HTTPCookieStorage.shared
        guard let cookies = stor.cookies else { return "" }
        if let id = cookies.first(where: { $0.name == "ds_user_id" })?.value {
            return id
        } else {
            return ""
        }
    }
    
    
    /// instagram的baseurl
    var baseUrl: URL = URL(string: "https://i.instagram.com")!
    
}

class DDApiHandle: PluginType {
    func willSend(_ request: any RequestType, target: any TargetType) {
        
    }
    
    func didReceive(_ result: Result<Response, MoyaError>, target: any TargetType) {
        // 获取请求状态码
        switch result {
        case .success:
            break
        case .failure(let error):
            switch error {
            case .underlying(let nsError as NSError, _):
                // 网络异常 (无网络、超时、断开)
                if nsError.domain == NSURLErrorDomain {
                    switch nsError.code {
                    case NSURLErrorTimedOut:
                        print("⏰ 请求超时")
                        NotificationCenter.default.post(name: NSNotification.Name(kInsNetworkError), object: nil, userInfo: ["error": "Failed to fetch data, please retry later."])
                        
                    default:
                        print("其他网络错误：\(nsError.code) - \(nsError.localizedDescription)")
                        NotificationCenter.default.post(name: NSNotification.Name(kInsNetworkError), object: nil, userInfo: ["error": "Network error, please check your connection."])
                    }
                } else {
                    print("其他错误：\(nsError.localizedDescription)")
                    NotificationCenter.default.post(name: NSNotification.Name(kInsNetworkError), object: nil, userInfo: ["error": "Network error, please check your connection."])
                }
            default:
                print("其他错误：\(error.localizedDescription)")
                NotificationCenter.default.post(name: NSNotification.Name(kInsNetworkError), object: nil, userInfo: ["error": "Network error, please check your connection."])
            }
            ApiRequest.session.cancelAllRequests()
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


class DisposeBagHelper {
    public static let share = DisposeBagHelper()
    public required init() {}
    public let disposeBag = DisposeBag()
}
