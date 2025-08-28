//
//  DDStoriesStatisticsView.swift
//  ins
//
//  Created by 陶博 on 2025/8/28.
//

import SwiftUI
import UIAdapter

struct DDStoriesStatisticsView: View {
    
    @ObservedObject var vm: DDStoriesViewModel
    
    var body: some View {
        HStack(spacing: 0) {
            VStack {
                Text("\(vm.postsDataSource.count)")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .heavy))
                Text("Total Posts")
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 12.zoom()))
            }
            .frame(maxWidth: .infinity)
            VStack {
                Text("\(vm.getPostsLikesCount())")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .heavy))
                Text("Likes")
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 12.zoom()))
            }
            .frame(maxWidth: .infinity)
            VStack {
                Text("\(vm.getPostsCommentsCount())")
                    .foregroundStyle(.white)
                    .font(.system(size: 28, weight: .heavy))
                Text("Comments")
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 12.zoom()))
            }
            .frame(maxWidth: .infinity)
        }
        .frame(height: 54.zoom())
    }
}

#Preview {
    DDStoriesStatisticsView(vm: DDStoriesViewModel())
}
