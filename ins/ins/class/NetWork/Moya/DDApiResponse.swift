//
//  TRCApiResponse.swift
//  TV Remote Control
//
//  Created by 陶博 on 2025/3/10.
//

import Foundation
import HandyJSON

class DDApiResponse<T>: HandyJSON {
    var Code = 0
    var Message = ""
    var Data: T?
    required init() {}
    
//    lazy var isSuccess: Bool = {
//        Code == 1
//    }()
    
}
