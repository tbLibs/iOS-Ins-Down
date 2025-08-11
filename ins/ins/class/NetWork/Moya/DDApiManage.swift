//
//  TRCApiManage.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import RxSwift
import HandyJSON
import RxCocoa
import Moya
import Alamofire

// 创建一个带有自定义 SessionDelegate 的 Session
//let session = Session(
//    delegate: CustomSessionDelegate(),
//    serverTrustManager: nil
//)

 var ApiRequest = MoyaProvider<ApiType>(plugins: [DDApiHandle()])
// swiftlint:disable identifier_name
//var ApiRequest = MoyaProvider<ApiType>(session: session, plugins: [TRCApiHandle()])
// swiftlint:enable identifier_name

enum ApiType {
    ///  通过用户名查询用户详情
    case getUserInfo
    
}

extension ApiType: TargetType {
    
    
    var baseURL: URL {
        switch self {
            
        case .getUserInfo:
            return URL(string: "http://:8060")!
        }
        
    }
    
    var path: String {
        switch self {
        case .getUserInfo:
            return "/launch/"
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .getUserInfo:
                .post
        }
    }
    
    var task: Moya.Task {
        var parmerDic = [String: Any]()
        var encoding: ParameterEncoding
        switch self.method {
        case .post, .put:
            encoding = JSONEncoding.default
        default:
            encoding = URLEncoding.default
        }
        
        switch self {
        case .getUserInfo:
            break
        }
        return .requestParameters(parameters: parmerDic, encoding: encoding)
        
    }
    
    var headers: [String : String]? {
        switch self {
        case .getUserInfo:
            return DDApiTool.share.headers()
        }
    }
    
}
