//
//  DDAnalyticsView.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import SwiftUI

struct DDAnalyticsView: View {
    
    @ObservedObject var vm: DDAnalyticsViewModel
    
    var body: some View {
        Text("DDAnalyticsView")
    }
}

#Preview {
    DDAnalyticsView(vm: DDAnalyticsViewModel())
}
