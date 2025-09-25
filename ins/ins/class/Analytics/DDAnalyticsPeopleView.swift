//
//  DDAnalyticsPeopleView.swift
//  ins
//
//  Created by 陶博 on 2025/8/25.
//

import SwiftUI
import Kingfisher
import UIAdapter
import TBBasicLib
import AlertToast
import GoogleMobileAds

struct DDAnalyticsPeopleView: View {
    
    @ObservedObject var vm: DDAnalyticsPeopleViewModel
    
    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                Divider()
                    .background(Color(hex: "#343434").ignoresSafeArea(edges: .bottom))
                
                if vm.peopleArr.isEmpty {
                    VStack(spacing: 12) {
                        Image(.imgStoriesNofollow)
                        Text("No users yet".local())
                            .foregroundStyle(Color(hex: "#535353"))
                            .font(.system(size: 16.zoom()))
                    }
                    .frame(maxWidth: .infinity , maxHeight: .infinity)
                    .ignoresSafeArea()
                    .padding(.top, -80.zoom())
                } else {
                    List (Array(vm.peopleArr.enumerated()), id: \.element.combineId) { index, item in
                        HStack(spacing: 0) {
                            HStack(spacing: 12) {
                                KFImage(URL(string: item.profile_pic_url))
                                    .placeholder({
                                        Image(.icPeopleHeader)
                                    })
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 46.zoom(), height: 46.zoom())
                                    .cornerRadius(23.zoom())
                                VStack (alignment: .leading, spacing: 3) {
                                    Text(item.username)
                                        .foregroundStyle(Color.white)
                                        .font(.system(size: 16.zoom()))
                                    Text(item.full_name)
                                        .foregroundStyle(Color(hex: "#9D9D9D"))
                                        .font(.system(size: 12.zoom()))
                                }
                            }
                            .frame(width: (KWidth) - (132.zoom()), alignment: .leading)
                            .contentShape(Rectangle())
                            .onTapGesture {
                                // 跳转用户主页
                                vm.toInstagramFor(username: item.username)
                            }
                            .blur(radius: vm.getBlurRadius()) // 模糊度
                            Spacer()
                            Button {
                                // 取关/关注
                                vm.followOrUnFollowUser(item: item)
                            } label: {
                                if vm.loadingUsernames.contains(item.combineId) {
                                    RoundedCorner(radius: 8, corners: .allCorners)
                                        .fill(item.isFollowed ? Color.clear : Color(hex: "#007AFF"))
                                        .frame(width: 100.zoom(), height: 32.zoom())
                                        .overlay {
                                            RoundedCorner(radius: 8)
                                                .stroke(Color(hex: "#9D9D9D"), lineWidth: item.isFollowed ? 1 : 0)
                                        }
                                        .overlay {
                                            ProgressView()
                                                .tint(Color.white)
                                        }
                                } else {
                                    Text(item.isFollowed ? "Unfollow".local() : "Follow".local())
                                        .font(.system(size: 14.zoom(), weight: .medium))
                                        .foregroundStyle(Color.white)
                                        .frame(width: 100.zoom(), height: 32.zoom())
                                        .background(item.isFollowed ? Color.clear : Color(hex: "#007AFF"))
                                        .cornerRadius(8)
                                        .overlay {
                                            RoundedCorner(radius: 8)
                                                .stroke(Color(hex: "#9D9D9D"), lineWidth: item.isFollowed ? 1 : 0)
                                        }
                                }
                            }
                        }
                        
                        .listRowBackground(Color.clear)
                        .listRowInsets(EdgeInsets(top: 15.zoom(), leading: 16.zoom(), bottom: 0, trailing: 16.zoom()))
                        .listRowSeparator(.hidden)
                    }
                    .listStyle(.plain)
                    .simultaneousGesture(
                        DragGesture()
                            .onEnded { value in
                                let vertical = value.translation.height
                                let horizontal = value.translation.width
                                
                                // 竖直方向明显大于水平方向才算上下滑
                                if abs(vertical) > abs(horizontal) {
                                    if vertical > 0 {
                                        print("下滑")
                                    } else {
                                        print("上滑")
                                    }
                                    vm.slideList()
                                }
                            }
                    )
                }
                if vm.isVip == false {
                    let adSize = currentOrientationAnchoredAdaptiveBanner(width: KWidth)
                    DDBannerViewContainer(adSize)
                        .frame(width: adSize.size.width, height: adSize.size.height)
                        .background(.hex("#232323"))
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(Color(hex: "#010101"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(vm.typeStr)
                        .foregroundStyle(.white)
                        .font(.system(size: 16, weight: .medium))
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        vm.goBack?()
                    } label: {
                        Image(.icTopnavigationBack)
                    }
                }
            }
            .toast(isPresenting: $vm.showError, alert: {
                AlertToast(type: .regular, title: "request fail".local())
            })
        }
    }
}

#Preview {
    DDAnalyticsPeopleView(vm: DDAnalyticsPeopleViewModel())
}
