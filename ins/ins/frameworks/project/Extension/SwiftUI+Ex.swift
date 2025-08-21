//
//  SwiftUI+Ex.swift
//  ins
//
//  Created by 陶博 on 2025/8/18.
//

import Foundation
import SwiftUI


/// 添加指定圆角
struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
