//
//  DDStoriesView.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import SwiftUI

struct DDStoriesView: View {
    
    @ObservedObject var vm: DDStoriesViewModel
    
    var body: some View {
        Text("DDStoriesView")
    }
}

#Preview {
    DDStoriesView(vm: DDStoriesViewModel())
}
