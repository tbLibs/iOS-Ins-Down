//
//  DDStoriesStatisticsView.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import SwiftUI

struct DDStoriesStatisticsView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    var body: some View {
        HStack(spacing: 0) {
            VStack {
                Text("\(vm.getStoriesCount())")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .heavy))
                Text("Stories".local())
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 12.zoom()))
            }
            .frame(maxWidth: .infinity)
            VStack {
                Text("\(vm.getStoriesTotalViewsCount())")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .heavy))
                Text("Total Views".local())
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 12.zoom()))
            }
            .frame(maxWidth: .infinity)
        }
        .frame(height: 54.zoom())
    }
}

#Preview {
    DDStoriesStatisticsView(vm: DDFeedViewModel())
}
