//
//  Color+Ex.swift
//  TVRemoteControlSwiftUI
//
//  Created by 陶博 on 2025/5/15.
//

import Foundation
import SwiftUI
import TBBasicLib

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int = UInt64()
        Scanner(string: hex).scanHexInt64(&int)

        let a, r, g, b: UInt64
        switch hex.count {
        case 3: // RGB (12-bit)
            (a, r, g, b) = (255,
                            (int >> 8) * 17,
                            (int >> 4 & 0xF) * 17,
                            (int & 0xF) * 17)
        case 6: // RGB (24-bit)
            (a, r, g, b) = (255,
                            int >> 16,
                            int >> 8 & 0xFF,
                            int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24,
                            int >> 16 & 0xFF,
                            int >> 8 & 0xFF,
                            int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
    
    static func hex(_ hex: String) -> Color {
        Color(hex: hex)
    }
    
}

extension UIColor {
    static var theme: UIColor {
        UIColor(hex: "#A36BFA") ?? .clear
    }
    
    static var color333333: UIColor {
        UIColor(hex: "#333333") ?? .clear
    }
    
    static var color666666: UIColor {
        UIColor(hex: "#666666") ?? .clear
    }
    
    static var colorDCDCDC: UIColor {
        UIColor(hex: "#DCDCDC") ?? .clear
    }
    
    static var color999999: UIColor {
        UIColor(hex: "#999999") ?? .clear
    }
    
}

extension LinearGradient {
    
    /// 背景的渐变色
    static var remoteBackground: LinearGradient {
        LinearGradient(
            stops: [
                .init(color: Color(red: 0.11, green: 0.11, blue: 0.11), location: 0.42),
                .init(color: Color(red: 0.07, green: 0.07, blue: 0.07), location: 1.00)
            ],
            startPoint: UnitPoint(x: 0, y: 0.52),
            endPoint: UnitPoint(x: 1, y: 0.51)
        )
    }
    
    /// btn的渐变色
    static var btnBackground: LinearGradient {
        LinearGradient(
            stops: [
                Gradient.Stop(color: Color(red: 0.37, green: 0.24, blue: 0.58), location: 0.00),
                Gradient.Stop(color: Color(red: 0.57, green: 0.36, blue: 0.88), location: 1.00)
            ],
            startPoint: UnitPoint(x: 0, y: 0),
            endPoint: UnitPoint(x: 1.01, y: 1)
        )
    }
}
