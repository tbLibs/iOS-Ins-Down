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

/// 分页控制器
struct PageControl: UIViewRepresentable {
    @Binding var currentPage: Int
    var numberOfPages: Int
    
    typealias UIViewType = UIPageControl
    
    func makeUIView(context: Context) -> UIPageControl {
        let pageControl = UIPageControl()
        pageControl.pageIndicatorTintColor = .white.withAlphaComponent(0.3)
        pageControl.currentPageIndicatorTintColor = .white
        pageControl.addTarget(
            context.coordinator,
            action: #selector(Coordinator.valueChanged(_:)),
            for: .valueChanged
        )
        
        pageControl.currentPage = currentPage
        pageControl.numberOfPages = numberOfPages
        
        return pageControl
    }
    
    func updateUIView(_ uiView: UIPageControl, context: Context) {
        if uiView.currentPage != currentPage {
            uiView.currentPage = currentPage
        }
        if uiView.numberOfPages != numberOfPages {
            uiView.numberOfPages = numberOfPages
        }
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(value: $currentPage)
    }
    
    class Coordinator: NSObject {
        var currentPage: Binding<Int>
        
        init(value: Binding<Int>) {
            self.currentPage = value
        }
        
        @objc func valueChanged(_ pageControl: UIPageControl) {
            self.currentPage.wrappedValue = pageControl.currentPage
        }
    }
}

/// 修改swiftUI中的背景色
struct BackgroundColorView: UIViewRepresentable {
    var color: Color

    init(color: Color = .clear) {
        self.color = color
    }

    func makeUIView(context: Context) -> UIView {
        return InnerView(color: color)
    }

    func updateUIView(_ uiView: UIView, context: Context) {}

    private class InnerView: UIView {
        let color: Color

        init(color: Color) {
            self.color = color
            super.init(frame: .zero)
        }

        required init?(coder: NSCoder) {
            fatalError("init(coder:) has not been implemented")
        }

        override func didMoveToWindow() {
            super.didMoveToWindow()
            superview?.superview?.backgroundColor = UIColor(color)
        }
    }
}
