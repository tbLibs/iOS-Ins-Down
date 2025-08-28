//
//  DDStoriesView.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import SwiftUI
import UIAdapter
import Kingfisher
import BottomSheet

enum StoriesTabType: String, CaseIterable {
    case Posts, Stories
}

struct DDStoriesView: View {
    
    @ObservedObject var vm: DDStoriesViewModel
    
    /// 选中的是posts/stories
    @State var selectStatus: StoriesTabType = .Posts
    
    /// 帖子的抽屉
    @State var bottomSheetPosition: BottomSheetPosition = .hidden
    
    /// stories的抽屉
//    @State var storiesBottomSheetPosition: BottomSheetPosition = .hidden
    
    var body: some View {
        VStack(spacing: 0) {
            // 切换标签
            DDStoriesTabView(status: $selectStatus)
                .padding(.top, KStatusBarHeight)
            
            TabView(selection: $selectStatus) {
                ForEach(StoriesTabType.allCases, id: \.self) { storiesTabType in
                    VStack(spacing: 0) {
                        // 筛选
                        HStack {
                            HStack {
                                Text("Recent:")
                                    .foregroundStyle(Color(hex: "#9D9D9D"))
                                    .font(.system(size: 14.zoom()))
                                Text(vm.postsSelectRecent.title)
                                    .foregroundStyle(Color(hex: "#0F8FFF"))
                                    .font(.system(size: 14.zoom()))
                                Image(.icCommonDowntarrow)
                            }
                            .padding(.leading, 16.zoom())
                            .onTapGesture {
                                // 弹出底部抽屉
                                DDCommon.shared.setTabbarHidden(true)
                                vm.postsScreeningType = .Recent
                                bottomSheetPosition = .dynamic
                            }
                            Spacer()
                            HStack {
                                Text("Sort:")
                                    .foregroundStyle(Color(hex: "#9D9D9D"))
                                    .font(.system(size: 14.zoom()))
                                Text(vm.postsSelectSort.title)
                                    .foregroundStyle(Color(hex: "#0F8FFF"))
                                    .font(.system(size: 14.zoom()))
                                Image(.icCommonDowntarrow)
                            }
                            .padding(.trailing, 16.zoom())
                            .onTapGesture {
                                // 弹出底部抽屉
                                DDCommon.shared.setTabbarHidden(true)
                                vm.postsScreeningType = .Sort
                                bottomSheetPosition = .dynamic
                            }
                        }
                        .frame(height: 44.zoom())
                        .padding(.top, 8.zoom())
                        
                        // 统计数据
                        DDStoriesStatisticsView(vm: vm)
                            .padding(.top, 12)
                            .padding(.bottom, 24)
                        // 数据
                        DDStoriesGridView(vm: vm)
                    }
                    .tag(storiesTabType)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        
        .background(.hex("#010101"))
        .ignoresSafeArea()
        // 底部抽屉
        .bottomSheet(bottomSheetPosition: $bottomSheetPosition, switchablePositions: [.dynamic], headerContent: {
            VStack(spacing: 0) {
                Text(vm.postsScreeningType.rawValue)
                    .foregroundStyle(.white)
                    .font(.system(size: 18.zoom(), weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56.zoom())
                    .overlay(alignment: .leading) {
                        Button {
                            bottomSheetPosition = .hidden
                            DDCommon.shared.setTabbarHidden(false)
                        } label: {
                            Text("Cancel")
                                .foregroundStyle(Color(hex: "#0F8FFF"))
                                .font(.system(size: 16.zoom()))
                                .frame(height: 56.zoom())
                                .padding(.leading, 16.zoom())
                        }
                        
                    }
                Divider()
            }
            
        }, mainContent: {
            VStack(spacing: 0) {
                if vm.postsScreeningType == .Recent {
                    ForEach(DDRecentType.allCases, id: \.self) { item in
                        Button {
                            vm.postsSelectRecent = item
                            bottomSheetPosition = .hidden
                            DDCommon.shared.setTabbarHidden(false)
                            vm.refreshPostsData()
                        } label: {
                            Text(item.title)
                                .foregroundStyle(item == vm.postsSelectRecent ? Color(hex: "#0F8FFF") : Color(hex: "#9D9D9D"))
                                .frame(height: 56.zoom())
                                .frame(maxWidth: .infinity)
                        }
                        if DDRecentType.allCases.last != item {
                            Divider()
                        }
                    }
                } else {
                    ForEach(DDSortType.allCases, id: \.self) { item in
                        Button {
                            vm.postsSelectSort = item
                            bottomSheetPosition = .hidden
                            DDCommon.shared.setTabbarHidden(false)
                            vm.refreshPostsData()
                        } label: {
                            Text(item.title)
                                .foregroundStyle(item == vm.postsSelectSort ? Color(hex: "#0F8FFF") : Color(hex: "#9D9D9D"))
                                .frame(height: 56.zoom())
                                .frame(maxWidth: .infinity)
                        }
                        if DDSortType.allCases.last != item {
                            Divider()
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.bottom, KBottomHeight)
        })
        .enableBackgroundBlur(true)
        .backgroundBlurMaterial(.systemDark)
        .dragIndicatorColor(Color.hex("#707070"))
        .showDragIndicator(true)
        .enableContentDrag()
        .enableSwipeToDismiss()
        .enableTapToDismiss()
        .customBackground(
            Color(hex: "#232323")
                .cornerRadius(12)
        )
        .onDismiss {
            DDCommon.shared.setTabbarHidden(false)
        }
    }
}

#Preview {
    DDStoriesView(vm: DDStoriesViewModel())
}
