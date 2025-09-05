//
//  Int+ex.swift
//  ins
//
//  Created by 陶博 on 2025/8/21.
//

import Foundation
import SwiftUI

extension Int {
    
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
    
    /// 配置底部数据的bg颜色
    /// - Returns: 颜色
    func configBottomTextColor() -> Color {
        if self > 0 {
            return  Color(hex: "#2ECC47").opacity(0.2)
        }
        return  Color(hex: "#FA2E4A").opacity(0.2)
    }
    
}

extension Numeric where Self: Comparable {
    func formattedProfileCount(addPositive: Bool = false) -> String {
        var addPositive = addPositive
        if self < 0 { addPositive = false }
        let raw = Double("\(self)") ?? 0
        // 修正 -0.0 为正零
        let value = (raw == 0) ? 0 : raw
        let absValue = abs(value)

        let formatted: String
        switch absValue {
        case 0..<10_000:
            formatted = fmt(value: absValue.rounded(), maxFraction: 0, addPositive: addPositive)
        case 10_000..<1_000_000:
            let v = absValue / 1_000
            if v >= 1000 {
                formatted = fmt(value: v / 1000, maxFraction: 2, addPositive: addPositive) + "B"
            } else {
                formatted = fmt(value: v, maxFraction: 1, addPositive: addPositive) + "K"
            }
        case 1_000_000..<10_000_000_000:
            let v = absValue / 1_000_000
            if v >= 1000 {
                formatted = fmt(value: v / 1000, maxFraction: 2, addPositive: addPositive) + "B"
            } else {
                formatted = fmt(value: v, maxFraction: 2, addPositive: addPositive) + "M"
            }
        default:
            formatted = fmt(value: absValue / 1_000_000_000, maxFraction: 2, addPositive: addPositive) + "B"
        }

        return value < 0 ? "-" + formatted : formatted
    }

    private func fmt(value: Double, maxFraction: Int, addPositive: Bool) -> String {
        let nf = NumberFormatter()
        nf.numberStyle = .decimal
        nf.groupingSeparator = ","
        nf.minimumFractionDigits = 0
        nf.maximumFractionDigits = maxFraction
        nf.locale = .current
        nf.positivePrefix = addPositive ? "+" : ""
        return nf.string(from: NSNumber(value: value)) ?? "0"
    }
}
