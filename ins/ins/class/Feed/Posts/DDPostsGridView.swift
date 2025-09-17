//
//  DDFeedGridView.swift
//  ins
//
//  Created by 陶博 on 2025/8/28.
//

import SwiftUI
import Foundation
import Kingfisher
import TBBasicLib
import Refresh

struct DDPostsGridView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    let columns = Array(
        repeating: GridItem(.flexible(), spacing: 10.zoom()), // ✅ 设置列间距
        count: 3 // 列数
    )
    
    var body: some View {
        GeometryReader { geometryProxy in

            ScrollView {
                
//                RefreshHeader(refreshing: $vm.postsHeaderRefreshing) {
//                    vm.getPostsData()
//                } label: { _ in
//                    Group {
//                        if self.vm.postsHeaderRefreshing {
//                            Text("refreshing...")
//                        } else {
//                            Text("Pull to refresh")
//                        }
//                    }
//                }

                if vm.postsDataSource.isEmpty {
                    VStack(spacing: 12) {
                        Image(.imgStoriesNodata)
                        Text("No data available")
                            .foregroundStyle(Color(hex: "#535353"))
                            .font(.system(size: 16.zoom()))
                    }
                    
                    .frame(width: geometryProxy.size.width, height: geometryProxy.size.height)
                    .background(Color.green.opacity(0.2))
                    .padding(.top, 13.zoom())
                } else {
                    LazyVGrid(columns: columns, spacing: 10.zoom()) {
                        ForEach(vm.postsDataSource, id: \.uuid) { post in
                            KFImage(URL(string: vm.getPostImageUrl(post)))
                                .resizable()
                                .placeholder {
                                    Image(.icItemsPhoto)
                                        .resizable()
                                        .frame(width: (KWidth - 52.zoom())/3, height: (KWidth - 52.zoom())/3)
                                }
                                .frame(width: (KWidth - 52.zoom())/3, height: (KWidth - 52.zoom())/3)
                                .cornerRadius(8)
                                .overlay(alignment: .topLeading) {
                                    if vm.isHaveVideo(post) {
                                        Image(.icCastListVideo)
                                            .padding(EdgeInsets(top: 6, leading: 6, bottom: 0, trailing: 0))
                                    }
                                }
                                .overlay(alignment: .bottom) {
                                    Rectangle()
                                        .fill(LinearGradient(colors: [Color(hex: "000000").opacity(0),
                                                                      Color.black.opacity(0.7)],
                                                             startPoint: .top,
                                                             endPoint: .bottom))
                                        .frame(height: 28.zoom())
                                        .overlay {
                                            HStack {
                                                HStack(spacing: 4) {
                                                    Image(.icCastListHeart)
                                                    Text("\(post.like_count)")
                                                        .font(.system(size: 11))
                                                        .foregroundStyle(.white)
                                                }
                                                Spacer()
                                                HStack(spacing: 4) {
                                                    Image(.icCastListComments)
                                                    Text("\(post.comment_count)")
                                                        .font(.system(size: 11))
                                                        .foregroundStyle(.white)
                                                }
                                            }
                                            .padding(.horizontal, 8)
                                        }
                                }
                                .overlay {
                                    RoundedCorner(radius: 8)
                                        .stroke(Color.white.opacity(0.2), lineWidth: 1)
                                }
                                .onTapGesture {
                                    vm.clickPostsItem?(post)
                                }
                        }
                    }
                    .padding(.horizontal, 16.zoom())
                    .frame(minHeight: geometryProxy.size.height)
                }
                
                RefreshFooter(refreshing: $vm.postsFooterRefreshing) {
                    
                } label: {
                    if vm.postsNoMore {
                        Text("No more data !")
                            .foregroundStyle(.white)
                    } else {
                        Text("refreshing...")
                            .foregroundStyle(.white)
                    }
                }
                .noMore(vm.postsNoMore)
            }
            .enableRefresh()
            .refreshable {
                vm.getPostsData()
            }
            
        }
    }
}

#Preview {
    DDPostsGridView(vm: DDFeedViewModel())
}
