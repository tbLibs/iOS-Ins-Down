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
import PopupView

struct DDFeedView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    /// 选中的是posts/stories
    @State var selectStatus: FeedTabType = .Posts
    
    /// 帖子的抽屉
    @State var bottomSheetPosition = false
    
    var body: some View {
        ZStack {
            Color(hex: "#010101")
                .ignoresSafeArea()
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
                
                if vm.isVip == false {
                    // banner广告
                    let adSize = currentOrientationAnchoredAdaptiveBanner(width: KWidth)
                    DDBannerViewContainer(adSize)
                        .frame(width: adSize.size.width, height: adSize.size.height)
                        .background(.hex("#232323"))
                }
            }
            .ignoresSafeArea(.container, edges: .top)
            .onAppear(perform: {
                let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
                if isLogin == false {
                    // 没有登录  跳登录提示页
                    vm.isShowoLoginPop = true
                    DDBurialPoint.shared.pageName("insios_stories_unlogged")
                } else {
                    vm.isShowoLoginPop = false
                }
                vm.setBlurRadius()
            })
            
            if vm.isShowoLoginPop {
                // 登录弹框
                ZStack {
                    Color.black.opacity(0.7)
                    VStack {
                        Image(.icLoginTop)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120.zoom(), height: 120.zoom())
                            .padding(.top, 24.zoom())
                        
                        Text("Log in to get detailed account analysis and boost your fans growth!".local())
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.white)
                            .font(.system(size: 18.zoom(), weight: .medium))
                            .padding(.top, 16.zoom())
                            .padding(.horizontal, 16.zoom())
                        
                        Button {
                            // 去首页登录
                            DDCommon.shared.ddTabBarController.selectedIndex = 0
                        } label: {
                            Text("Log in with Instagram".local())
                                .foregroundStyle(.white)
                                .font(.system(size: 16.zoom(), weight: .medium))
                                .frame(width: 287.zoom(), height: 54.zoom())
                                .background(LinearGradient(colors: [Color(hex: "#4053D1"),
                                                                    Color(hex: "#DF3051"),
                                                                    Color(hex: "#FDC858")],
                                                           startPoint: .leading,
                                                           endPoint: .trailing))
                                .cornerRadius(16)
                        }
                        .padding(.top, 28.zoom())
                        .padding(.bottom, 24.zoom())
                    }
                    .frame(maxWidth: 327.zoom())
                    .background(Color(hex: "#232323"))
                    .cornerRadius(24)
                    .overlay(alignment: .top) {
                        Image(.icPopupBg)
                            .resizable()
                            .frame(maxWidth: .infinity, maxHeight: 200.zoom())
                    }
                    .overlay {
                        RoundedCorner(radius: 24)
                            .stroke(Color(hex: "#9D9D9D").opacity(0.2), lineWidth: 1)
                    }
                }
                .transition(.opacity)
            }
            
        }
        .popup(isPresented: $bottomSheetPosition) {
            VStack(spacing: 0) {
                RoundedCorner(radius: 3)
                    .fill(Color(hex: "#707070"))
                    .frame(width: 45.zoom(), height: 3.zoom())
                    .padding(.vertical, 12)
                
                Text(vm.postsScreeningType.rawValue.local())
                    .foregroundStyle(.white)
                    .font(.system(size: 18.zoom(), weight: .semibold))
                    .frame(maxWidth: .infinity)
                    .frame(height: 56.zoom())
                    .overlay(alignment: .leading) {
                        Button {
                            bottomSheetPosition = false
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
                
                VStack(spacing: 0) {
                    if selectStatus == .Posts {
                        if vm.postsScreeningType == .Recent {
                            ForEach(DDRecentType.allCases, id: \.self) { item in
                                Button {
                                    vm.postsSelectRecent = item
                                    bottomSheetPosition = false
                                    vm.getPostsData()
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
                                    bottomSheetPosition = false
                                    vm.getPostsData()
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
                                bottomSheetPosition = false
                                vm.sortStories()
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
            }
            .background(Color(hex: "#232323"))
            .clipShape(RoundedCorner(radius: 24, corners: [.topLeft, .topRight]))
        } customize: { parameters in
            parameters
                .position(.bottom)
                .backgroundColor(.black.opacity(0.3))
                .closeOnTap(false)
                .closeOnTapOutside(true)
                .displayMode(.sheet)
                .dragToDismiss(true)
                .isOpaque(true)
        }
        
        
    }
}

#Preview {
    DDFeedView(vm: DDFeedViewModel())
}
