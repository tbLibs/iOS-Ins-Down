//
//  DDStoriesViewController.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import UIKit

class DDStoriesViewController: DDViewController, SwiftUIable {

    var vm = DDStoriesViewModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        commonInit()
    }
    
    func commonInit() {
        let swiftUIView = DDStoriesView(vm: vm)
        
        setSwiftUIView(swiftUIView: swiftUIView)
    }

}

/// Stories的ViewModel
class DDStoriesViewModel: ObservableObject {
    
}
