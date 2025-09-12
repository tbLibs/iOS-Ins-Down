//
//  DDFeedView.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import SwiftUI
import UIAdapter
import Kingfisher
import BottomSheet
import TBBasicLib

struct DDFeedView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    /// 选中的是posts/stories
    @State var selectStatus: FeedTabType = .Posts
    
    /// 帖子的抽屉
    @State var bottomSheetPosition: BottomSheetPosition = .hidden
    
    var body: some View {
        VStack(spacing: 0) {
            // 切换标签
            DDFeedTabView(status: $selectStatus)
                .padding(.top, KStatusBarHeight)
            
            TabView(selection: $selectStatus) {
                ForEach(FeedTabType.allCases, id: \.self) { feedTabType in
                    VStack(spacing: 0) {
                        
                        if feedTabType == .Posts {
                            // 筛选的view
                            DDPostsFilterView(vm: vm, bottomSheetPosition: $bottomSheetPosition)
                            
                            // 统计数据
                            DDPostsStatisticsView(vm: vm)
                                .padding(.top, 12)
                                .padding(.bottom, 24)
                            // 数据
                            DDPostsGridView(vm: vm)
                        } else {
                            // 筛选的view
                            DDStoriesFilterView(vm: vm, bottomSheetPosition: $bottomSheetPosition)
                            // 统计数据
                            DDStoriesStatisticsView(vm: vm)
                                .padding(.top, 12)
                                .padding(.bottom, 24)
                            // 数据
                            DDStoriesGridView(vm: vm)
                        }
                        
                    }
                    .tag(feedTabType)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .onChange(of: selectStatus) { newValue in
                print(newValue)
                let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
                if isLogin == true {
                    if selectStatus == .Posts {
                        DDBurialPoint.shared.pageName("insios_stories_postlist")
                    } else {
                        DDBurialPoint.shared.pageName("insios_stories_storylist")
                    }
                    
                }
            }
        }
        .background(.hex("#010101"))
        .ignoresSafeArea()
        .onAppear(perform: {
//            let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
//            if isLogin == false {
//                // 没有登录  跳登录提示页
//                vm.isShowoLoginPop = true
//                DDBurialPoint.shared.pageName("insios_stories_unlogged")
//            } else {
//                vm.refreshPostsData()
//                vm.refreshStoriesData()
//            }
            vm.refreshPostsData()
            vm.refreshStoriesData()
        })
        
        
        // 底部抽屉
        .bottomSheet(bottomSheetPosition: $bottomSheetPosition, switchablePositions: [.dynamic], headerContent: {
            VStack(spacing: 0) {
                Text(vm.postsScreeningType.rawValue.local())
                    .foregroundStyle(.white)
                    .font(.system(size: 18.zoom(), weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56.zoom())
                    .overlay(alignment: .leading) {
                        Button {
                            bottomSheetPosition = .hidden
                            DDCommon.shared.setTabbarHidden(false)
                        } label: {
                            Text("Cancel".local())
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
                if selectStatus == .Posts {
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
                        ForEach(DDPostsSortType.allCases, id: \.self) { item in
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
                            if DDPostsSortType.allCases.last != item {
                                Divider()
                            }
                        }
                    }
                }
                else {
                    ForEach(DDStoriesSortType.allCases, id: \.self) { item in
                        Button {
                            vm.storiesSelectSort = item
                            bottomSheetPosition = .hidden
                            DDCommon.shared.setTabbarHidden(false)
                            vm.refreshStoriesData()
                        } label: {
                            Text(item.title)
                                .foregroundStyle(item == vm.storiesSelectSort ? Color(hex: "#0F8FFF") : Color(hex: "#9D9D9D"))
                                .frame(height: 56.zoom())
                                .frame(maxWidth: .infinity)
                        }
                        if DDStoriesSortType.allCases.last != item {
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
    DDFeedView(vm: DDFeedViewModel())
}
