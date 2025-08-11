//
//  DDCommon.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation

/// OB类型枚举
@objc enum ThemeType: Int {
    case def, one
}

@objc class DDCommon: NSObject {
    
    static let shared = DDCommon()
    
    /// OB的类型
    var themeType: ThemeType = .def
    
}

