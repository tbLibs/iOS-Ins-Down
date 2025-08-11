//
//  DDSwiftUIable.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import Foundation
import SwiftUI

protocol DDSwiftUIable: UIViewController {
    
    func setSwiftUIView<Content: View>(swiftUIView: Content)
    
}

extension DDSwiftUIable {
    
    func setSwiftUIView<Content: View>(swiftUIView: Content) {
        let hostingController = UIHostingController(rootView: swiftUIView)
        hostingController.view.frame = view.bounds
        // 添加为子控制器
        addChild(hostingController)
        view.addSubview(hostingController.view)
        hostingController.didMove(toParent: self)
    }
}
