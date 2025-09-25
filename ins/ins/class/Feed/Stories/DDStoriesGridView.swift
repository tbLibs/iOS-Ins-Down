//
//  DDStoriesGridView.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import SwiftUI
import UIAdapter
import TBBasicLib
import Kingfisher

struct DDStoriesGridView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    let columns = Array(
        repeating: GridItem(.flexible(), spacing: 10.zoom()), // ✅ 设置列间距
        count: 3 // 列数
    )
    
    var body: some View {
        if vm.storiesDataSource.isEmpty {
            VStack(spacing: 12) {
                Image(.imgStoriesNodata)
                Text("No data available")
                    .foregroundStyle(Color(hex: "#535353"))
                    .font(.system(size: 16.zoom()))
                    
            }
            .frame(maxWidth: .infinity , maxHeight: .infinity)
            .ignoresSafeArea()
            .padding(.top, -80.zoom())
        }
        else {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 10.zoom()) {
                    ForEach(vm.storiesDataSource, id: \.uuid) { storie in
                        KFImage(URL(string: vm.getStorieImageUrl(storie)))
                            .resizable()
                            .placeholder {
                                Image(.icItemsVideo)
                                    .resizable()
                                    .frame(width: (KWidth - 52.zoom())/3, height: (KWidth - 52.zoom())/3)
                            }
                            .frame(width: (KWidth - 52.zoom())/3, height: (KWidth - 52.zoom())/3)
                            .cornerRadius(8)
                            .overlay(alignment: .top) {
                                Rectangle()
                                    .fill(LinearGradient(colors: [Color.black.opacity(0.5),
                                                                  Color.black.opacity(0)],
                                                         startPoint: .top,
                                                         endPoint: .bottom))
                                    .frame(height: 28.zoom())
                                    .overlay {
                                        HStack(spacing: 4) {
                                            Image(.icCastListEye)
                                            Text("\(storie.total_viewer_count)")
                                                .font(.system(size: 12.zoom()))
                                                .foregroundStyle(.white)
                                        }
                                        .frame(maxWidth: .infinity, alignment: .leading)
                                        .padding(.leading, 6.zoom())
                                    }
                            }
                        
                            .overlay {
                                RoundedCorner(radius: 8)
                                    .stroke(Color.white.opacity(0.2), lineWidth: 1)
                            }
                            .onTapGesture {
                                vm.clickStoriesItem?(storie)
                            }
                    }
                }
                .padding(.horizontal, 16.zoom())
            }
//            .refreshable {
//                vm.getStoriesData()
//            }
        }
    }
}

#Preview {
    DDStoriesGridView(vm: DDFeedViewModel())
}
