//
//  DDAnalyticsViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import UIKit
import SwiftUI

class DDAnalyticsViewController: DDViewController, SwiftUIable {
    
    var vm = DDAnalyticsViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        commonInit()
    }
    
    func commonInit() {
        let swiftUIView = DDAnalyticsView(vm: vm)
        
        setSwiftUIView(swiftUIView: swiftUIView)
    }

}

class DDAnalyticsViewModel: ObservableObject {
    
}
