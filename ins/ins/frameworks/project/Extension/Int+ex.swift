//
//  Int+ex.swift
//  ins
//
//  Created by 陶博 on 2025/8/21.
//

import Foundation
import SwiftUI

extension Int {
    
    /// 给数字添加符号【+】 和 【-】
    /// - Returns: 字符串
    func addSymbol() -> String {
        if self > 0 {
            return "+\(self)"
        }
        return "\(self)"
    }
    
    /// 配置背景色
    /// - Returns: 颜色
    func configBackground() -> Color {
        if self > 0 {
            return Color(hex: "#2ECC47")
        }
        return Color(hex: "#FA2E4A")
    }
    
    /// 配置字体的颜色
    /// - Returns: 颜色
    func configTextColor() -> Color {
        if self > 0 {
            return Color(hex: "#2ECC47")
        }
        return Color(hex: "#FA2E4A")
    }
    
}
