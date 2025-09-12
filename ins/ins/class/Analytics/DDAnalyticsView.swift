//
//  DDAnalyticsView.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import SwiftUI
import UIAdapter
import SwiftUIIntrospect
import Kingfisher
import BottomSheet
import SwiftUIX
import TBBasicLib
import AlertToast

struct DDAnalyticsView: View {
    
    @ObservedObject var vm: DDAnalyticsViewModel
    
    @State var bottomSheetPosition: BottomSheetPosition = .hidden
    
    var body: some View {
        
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    Image(.analyticsTopBg)
                        .resizable()
                        .frame(maxWidth: .infinity, maxHeight: 280.zoom())
                        .overlay(alignment: .top, content: {
                            // 名字
                            Text(vm.userInfo?.username == nil ? "Instagram.username" : vm.userInfo?.username ?? "")
                                .foregroundStyle(.white)
                                .font(.system(size: 18.zoom(), weight: .medium))
                                .padding(.top, KStatusBarHeight)
                        })
                        .overlay(alignment: .top) {
                            if vm.isLoading {
                                Text("Fetching data...")
                                    .padding(.top, KStatusBarHeight + 35)
                                    .foregroundStyle(.white.opacity(0.7))
                                    .font(.system(size: 12))
                            } else {
                                EmptyView()
                            }
                        }
                        .overlay {
                            HStack(spacing: 17.zoom()) {
                                // 粉丝数
                                VStack {
                                    Text("\(vm.userInfo?.follower_count.formattedProfileCount() ?? "0")")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 30.zoom(), weight: .bold))
                                        
                                    Text("Followers".local())
                                        .foregroundStyle(.white.opacity(0.7))
                                        .font(.system(size: 14.zoom()))
                                }
                                .frame(maxWidth: 118.zoom(), maxHeight: 80.zoom())
                                .overlay(alignment: .topTrailing) {
                                    Text(vm.userInfo?.getFollowersChange().formattedProfileCount(addPositive: true) ?? "")
                                        .padding(.horizontal, 4)
                                        .background(vm.userInfo?.getFollowersChange().configBackground() ?? Color.clear)
                                        .foregroundStyle(.white)
                                        .font(.system(size: 11.zoom(), weight: .bold))
                                        .cornerRadius(8)
                                        .frame(height: 16)
                                        .hidden((vm.userInfo?.getFollowersChange() ?? 0) == 0)
                                        
                                }
                                .onTapGesture {
                                    vm.goFollowersView?()
                                }
                                
                                // 头像
                                ZStack {
                                    
                                    KFImage(URL(string: vm.userInfo?.profile_pic_url ?? ""))
                                        .placeholder {
                                            Image(.icMainHeader)
                                        }
                                        .onFailure { error in
                                            print("加载失败：\(error.localizedDescription)")
                                        }
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 72.zoom(), height: 72.zoom())
                                        .overlay(content: {
                                            RoundedCorner(radius: 36.zoom())
                                                .stroke(Color.white.opacity(0.7), lineWidth: 5)
                                        })
                                        .cornerRadius(36.zoom())
                                        .onTapGesture {
                                            // 弹出底部抽屉
                                            let isLogin: Bool = DDUserDefaults.getValue(forKey: kUserInsLogin) as? Bool ?? false
                                            if isLogin == false {
                                                // 没有登录  跳登录引导页
                                                DDRoute.shared.toLogin()
                                            } else {
                                                DDCommon.shared.setTabbarHidden(true)
                                                bottomSheetPosition = .dynamic
                                            }
                                        }
                                    // 黑色透明背景
                                    Circle()
                                        .trim(from: 0, to: 1)
                                        .stroke(
                                            AngularGradient(
                                                gradient: Gradient(colors: vm.isLoading ? [Color.black.opacity(0.1)] : [Color.clear]),
                                                center: .center
                                            ),
                                            style: StrokeStyle(lineWidth: 3, lineCap: .round)
                                        )
                                        .rotationEffect(.degrees(-90))  // 让进度从顶部开始
                                        .frame(width: 80.zoom(), height: 80.zoom())
                                    
                                    // 进度
                                    Circle()
                                        .trim(from: 0, to: min(max(vm.progress, 0), 1))  // 动态裁剪显示比例
                                        .stroke(
                                            AngularGradient(
                                                gradient: Gradient(colors: vm.isLoading ? [Color(hex: "#74FFC8")] : [Color.clear]),
                                                center: .center
                                            ),
                                            style: StrokeStyle(lineWidth: 3, lineCap: .round)
                                        )
                                        .rotationEffect(.degrees(-90))  // 让进度从顶部开始
                                        .frame(width: 80.zoom(), height: 80.zoom())
                                        .animation(.easeInOut, value: vm.progress)
                                }
                                
                                // 关注数
                                VStack {
                                    Text(vm.userInfo?.following_count.formattedProfileCount() ?? "0")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 30.zoom(), weight: .bold))
                                    Text("Following".local())
                                        .foregroundStyle(.white.opacity(0.7))
                                        .font(.system(size: 14.zoom()))
                                }
                                .frame(maxWidth: 118.zoom(), maxHeight: 80.zoom())
                                .overlay(alignment: .topTrailing) {
                                    Text(vm.userInfo?.getFollowingChange().formattedProfileCount(addPositive: true) ?? "")
                                        .padding(.horizontal, 4)
                                        .background(vm.userInfo?.getFollowingChange().configBackground() ?? Color.clear)
                                        .foregroundStyle(.white)
                                        .font(.system(size: 11.zoom(), weight: .bold))
                                        .cornerRadius(8)
                                        .frame(height: 16)
                                        .hidden((vm.userInfo?.getFollowingChange() ?? 0) == 0)
                                }
                                .onTapGesture {
                                    vm.goFollowingView?()
                                }
                            }
                            .padding(.top, 20.zoom())
                        }
                        
                    VStack(spacing: 0) {
                        HStack(spacing: 10) {
                            // Posts帖子数
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(hex: "#1B1B1B"))
                                .frame(width: 108.zoom(), height: 65.zoom())
                                .overlay {
                                    VStack {
                                        Text(vm.userInfo?.media_count.formattedProfileCount() ?? "0")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 24.zoom(), weight: .bold))
                                        Text("Posts".local())
                                            .foregroundStyle(Color(hex: "#9D9D9D"))
                                            .font(.system(size: 12.zoom()))
                                    }
                                }
                                .overlay(alignment: .topTrailing) {
                                    Text(vm.userInfo?.getPostsCountChange().formattedProfileCount(addPositive: true) ?? "")
                                        .padding(.horizontal, 4)
                                        .foregroundStyle(vm.userInfo?.getPostsCountChange().configTextColor() ?? Color.clear)
                                        .font(.system(size: 10.zoom(), weight: .medium))
                                        .background(vm.userInfo?.getPostsCountChange().configBackground().opacity(0.2) ?? Color.clear)
                                        .clipShape(RoundedCorner(radius: 12, corners: [.topRight, .bottomLeft]))
                                        .hidden((vm.userInfo?.getPostsCountChange() ?? 0) == 0)
                                        
                                }
                            // Likes
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(hex: "#1B1B1B"))
                                .frame(width: 108.zoom(), height: 65.zoom())
                                .overlay {
                                    VStack {
                                        Text(vm.userInfo?.getTotalLikeCount().formattedProfileCount() ?? "0")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 24.zoom(), weight: .bold))
                                        Text("Likes".local())
                                            .foregroundStyle(Color(hex: "#9D9D9D"))
                                            .font(.system(size: 12.zoom()))
                                    }
                                }
                                .overlay(alignment: .topTrailing) {
                                    Text(vm.userInfo?.getLikesCountChange().formattedProfileCount(addPositive: true) ?? "")
                                        .padding(.horizontal, 4)
                                        .foregroundStyle(vm.userInfo?.getLikesCountChange().configTextColor() ?? Color.clear)
                                        .font(.system(size: 10.zoom(), weight: .medium))
                                        .background(vm.userInfo?.getLikesCountChange().configBackground().opacity(0.2) ?? Color.clear)
                                        .clipShape(RoundedCorner(radius: 12, corners: [.topRight, .bottomLeft]))
                                        .hidden((vm.userInfo?.getLikesCountChange() ?? 0) == 0)
                                    
                                }
                            // Comments
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(hex: "#1B1B1B"))
                                .frame(width: 108.zoom(), height: 65.zoom())
                                .overlay {
                                    VStack {
                                        Text(vm.userInfo?.getTotalCommentCount().formattedProfileCount() ?? "0")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 24.zoom(), weight: .bold))
                                        Text("Comments".local())
                                            .foregroundStyle(Color(hex: "#9D9D9D"))
                                            .font(.system(size: 12.zoom()))
                                    }
                                }
                                .overlay(alignment: .topTrailing) {
                                    Text(vm.userInfo?.getCommentCountChange().formattedProfileCount(addPositive: true) ?? "")
                                        .padding(.horizontal, 4)
                                        .foregroundStyle(vm.userInfo?.getCommentCountChange().configTextColor() ?? Color.clear)
                                        .font(.system(size: 10.zoom(), weight: .medium))
                                        .background(vm.userInfo?.getCommentCountChange().configBackground().opacity(0.2) ?? Color.clear)
                                        .clipShape(RoundedCorner(radius: 12, corners: [.topRight, .bottomLeft]))
                                        .hidden((vm.userInfo?.getCommentCountChange() ?? 0) == 0)
                                }
                        }
                        .padding(.top, 46.zoom())
                        .padding(.bottom, 20.zoom())
                        
                        ForEach(Array(vm.analyticsArr.enumerated()), id: \.element.id) { index, item in
                            HStack(spacing: 12) {
                                Image(item.analyticsType.imageName)
                                    .padding(.vertical, 12.zoom())
                                VStack(alignment: .leading, spacing: 0) {
                                    HStack {
                                        // 当前值
                                        Text(item.curValue.formattedProfileCount())
                                            .foregroundStyle(.white)
                                            .font(.system(size: 20.zoom(), weight: .semibold))
                                        
                                        // 变化值
                                        Text(item.changeValue.formattedProfileCount(addPositive: true))
                                            .font(.system(size: 11.zoom(), weight: .medium))
                                            .frame(height: 17.zoom())
                                            .padding(.horizontal, 6)
                                            .foregroundStyle(item.changeValue.configTextColor())
                                            .background(item.changeValue.configBottomTextColor())
                                            .cornerRadius(5)
                                            .hidden(item.changeValue == 0)
                                    }
                                    Spacer()
                                        .frame(maxHeight: 3.zoom())
                                    Text(item.analyticsType.titleString)
                                        .foregroundStyle(Color(hex: "#9D9D9D"))
                                        .font(.system(size: 12.zoom()))
                                }
                                Spacer()
                                Image(.icListRightarrow)
                                    .padding(.trailing, 16.zoom())
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                            .contentShape(Rectangle())
                            .onTapGesture(perform: {
                                vm.goPeopleView?(item.analyticsType)
                            })
                        }
                    }
                    .padding(.bottom, 20.zoom())
                    .background(Color(hex: "#010101"))
                    .clipShape(RoundedCorner(radius: 24, corners: [.topLeft, .topRight]))
                    
                    .overlay(alignment: .top) {
                        // 刷新的btn
                        RoundedRectangle(cornerRadius: 30.zoom())
                            .fill(
                                vm.isLoading ?
                                LinearGradient(colors: [Color(hex: "#D9D9D9")],
                                               startPoint: .leading, endPoint: .trailing) :
                                    LinearGradient(colors: [Color(hex: "#94D6FF"),
                                                            Color(hex: "#E8F0FF"),
                                                            Color(hex: "#FFB2E6"),
                                                            Color(hex: "#906CFF")],
                                                   startPoint: .leading, endPoint: .trailing)
                            )
                            .frame(width: 217.zoom(), height: 60.zoom())
                            .overlay(content: {
                                RoundedCorner(radius: 30.zoom())
                                    .path(in: CGRect(x: -2, y: -2, width: 217.zoom()+4, height: 60.zoom()+4))
                                    .stroke(Color.white.opacity(0.2), lineWidth: 4)
                            })
                            .overlay(content: {
                                VStack {
                                    HStack {
                                        if vm.isLoading {
                                            ProgressView()
                                        }
                                        
                                        Text(vm.isLoading ? "Updating".local() : "Update Analysis".local())
                                            .font(.system(size: 16.zoom(), weight: .semibold))
                                            .foregroundStyle(Color(hex: "#010101"))
                                    }
                                    Spacer()
                                        .frame(maxHeight: 5)
                                    Text("Last updated".local() + " \(vm.lastUpdatedTime) " + "minutes ago".local())
                                        .font(.system(size: 12.zoom()))
                                        .foregroundStyle(Color(hex: "#010101").opacity(0.7))
                                        .onAppear {
                                            vm.getLastUpdatedTime()
                                        }
                                }
                            })
                            .padding(.top, -30.zoom())
                            .onTapGesture {
                                debugPrint("点击刷新")
                                vm.updateAnalytics()
                            }
                            
                    }
                    .padding(.top, -25.zoom())
                }
                
            }
            .introspect(.scrollView, on: .iOS(.v15, .v16, .v17, .v18, .v26)) {
                $0.bounces = false
            }
            .ignoresSafeArea(edges: .top)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            .fullScreenCover(isPresented: $vm.isShowoLoginPop, content: {
                // 订阅弹框
                ZStack {
                    BackgroundColorView(color: Color.black.opacity(0.7))
                    VStack(spacing: 0) {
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
                            vm.clickLogin()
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
            })
            .transaction({ transaction in
                transaction.disablesAnimations = true
            })
            
            .fullScreenCover(isPresented: $vm.isShowVipPop, content: {
                // 订阅弹框
                ZStack {
                    BackgroundColorView(color: Color.black.opacity(0.7))
                        .onTapGesture {
                            vm.isShowVipPop = false
                        }
                    VStack(spacing: 0) {
                        
                        Image(.loginNorHeard)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 120.zoom(), height: 120.zoom())
                            .padding(.top, 24.zoom())
                            
                        Text("Your love has recently visited your profile!")
                            .multilineTextAlignment(.center)
                            .foregroundStyle(.white)
                            .font(.system(size: 18.zoom(), weight: .medium))
                            .padding(.top, 16.zoom())
                            .padding(.horizontal, 16.zoom())
                        
                        Button {
                            vm.goSubscribeVC?()
                        } label: {
                            Text("Discover who it is")
                                .foregroundStyle(.white)
                                .font(.system(size: 16.zoom(), weight: .medium))
                                .frame(maxWidth: 287.zoom() ,maxHeight: 54.zoom())
                                .background(LinearGradient(colors: [Color(hex: "#4053D1"),
                                                                    Color(hex: "#DF3051"),
                                                                    Color(hex: "#FDC858")],
                                                           startPoint: .leading,
                                                           endPoint: .trailing))
                                .cornerRadius(16)
                        }
                        .padding(.top, 28.zoom())
                        
                        Button {
                            vm.isShowVipPop = false
                        } label: {
                            Text("Continue with limited version")
                                .font(.system(size: 14.zoom()))
                                .underline(true, color: Color(hex: "#666666"))
                                .foregroundStyle(Color(hex: "#666666"))
                                .frame(maxHeight: 21.zoom())
                        }
                        .padding(.top, 20.zoom())
                        
                        Spacer()
                    }
                    .frame(width: 327.zoom(), height: 361.zoom())
                    .background(Color(hex: "#232323"))
                    .cornerRadius(24)
                    .overlay {
                        RoundedCorner(radius: 24)
                            .stroke(Color(hex: "#9D9D9D").opacity(0.2), lineWidth: 1)
                    }
                }
                .transition(.opacity)
                
            })
            .transaction({ transaction in
                transaction.disablesAnimations = true
            })
            // 底部抽屉
            .bottomSheet(bottomSheetPosition: self.$bottomSheetPosition, switchablePositions: [
                .dynamic
            ]) {
                VStack(spacing: 0) {
                    Button {
                        vm.updateAnalytics()
                        DDCommon.shared.setTabbarHidden(false)
                        bottomSheetPosition = .hidden
                    } label: {
                        Text("Update Analysis")
                            .foregroundStyle(Color(hex: "#9D9D9D"))
                            .frame(maxWidth: .infinity ,maxHeight: 56.zoom())
                    }
                    
                    Divider()
                    
                    Button {
                        vm.isShowLogoutAlert = true
                        DDCommon.shared.setTabbarHidden(false)
                        bottomSheetPosition = .hidden
                    } label: {
                        Text("Log out and delete data")
                            .foregroundStyle(Color(hex: "#9D9D9D"))
                            .frame(maxWidth: .infinity ,maxHeight: 56.zoom())
                    }
                    
                    Divider()
                    
                    Button {
                        DDCommon.shared.setTabbarHidden(false)
                        bottomSheetPosition = .hidden
                    } label: {
                        Text("Cancel")
                            .foregroundStyle(Color(hex: "#0F8FFF"))
                            .frame(maxWidth: .infinity ,maxHeight: 56.zoom())
                    }
                    
                }
                .frame(maxWidth: .infinity)
                .font(.system(size: 16.zoom()))
                .padding(.bottom, KBottomHeight)
            }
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
        .alert("All your data will be deleted locally. Are you sure to continue?".local(), isPresented: $vm.isShowLogoutAlert, actions: {
            Button("Cancel", role: .cancel) {}
            Button("Continue", role: .destructive) {
                DDBurialPoint.shared.coreAction("ins_manual_logout")
                vm.logout()
            }
        })
        .toast(isPresenting: $vm.isShowError, alert: {
            AlertToast(type: .regular, title: vm.errorString)
        })
        
    }
}

#Preview {
    DDAnalyticsView(vm: DDAnalyticsViewModel())
}
