//
//  DDPostsInfoView.swift
//  ins
//
//  Created by 陶博 on 2025/8/28.
//

import SwiftUI
import UIAdapter
import Kingfisher
import AVFoundation
import AVKit
import TBBasicLib
import SwiftUIIntrospect

struct DDPostsInfoView: View {
    
    @ObservedObject var vm: DDPostsInfoViewModel
    
    @State private var intrinsicSize: CGSize = .zero
    @State private var truncatedSize: CGSize = .zero
    
    @State var tabviewSelectIndex = 0
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "010101")
                    .ignoresSafeArea()
                
                if vm.postInfo.media_type == 1 {
                    // 单图片
                    KFImage(URL(string: vm.getSingleImageUrl() ?? ""))
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if vm.postInfo.media_type == 2 {
                    // 单视频
                    VideoPlayer(player: vm.player)
                        .disabled(true)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .onAppear {
                            vm.startPlay(url: vm.getSingleVideoUrl()!)
                        }
                        .onDisappear {
                            vm.removeObserver()
                        }
                        .introspect(.videoPlayer, on: .iOS(.v15, .v16, .v17, .v18, .v26)) { videoPlayer in
                            videoPlayer.showsPlaybackControls = false
                        }
                } else {
                    TabView(selection: $tabviewSelectIndex) {
                        ForEach(Array(vm.postInfo.carousel_media.enumerated()), id: \.element.uuid) { index, feed in
                            Group {
                                if feed.media_type == 1 {
                                    // 图片
                                    KFImage(URL(string: vm.getMultipleImageUrl(feed) ?? ""))
                                        .resizable()
                                        .scaledToFit()
                                } else {
                                    // 视频
                                    VideoPlayer(player: vm.player)
                                        .disabled(true)
                                        .onAppear {
                                            vm.startPlay(url: vm.getMultipleVideoUrl(feed)!)
                                        }
                                        .onDisappear {
                                            vm.removeObserver()
                                        }
                                        .introspect(.videoPlayer, on: .iOS(.v15, .v16, .v17, .v18, .v26)) { videoPlayer in
                                            videoPlayer.showsPlaybackControls = false
                                        }
                                }
                            }
                            .tag(index)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .overlay(alignment: .bottom) {
                        PageControl(currentPage: $tabviewSelectIndex,
                                    numberOfPages: vm.postInfo.carousel_media.count)
                            .padding(.bottom, 154.zoom())
                        
                    }
                }
                // 底部信息
                VStack(alignment: .leading) {
                    Spacer()
                    
                    Text(vm.postInfo.caption?.text ?? "")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .foregroundStyle(Color(hex: "#D9D9D9"))
                        .font(.system(size: 14.zoom()))
                        .multilineTextAlignment(.leading)
                        .background(GeometryReader(content: { geometryProxy1 in
                            Color.clear
                                .onAppear {
                                    intrinsicSize = geometryProxy1.size
                                }
                        }))
                        .hidden()
                    VStack(alignment: .leading) {
                        // 标题
                        Text(vm.postInfo.caption?.text ?? "")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundStyle(Color(hex: "#D9D9D9"))
                            .font(.system(size: 14.zoom()))
                            .multilineTextAlignment(.leading)
                            .lineLimit(3)
                            .background(GeometryReader(content: { geometryProxy in
                                Color.clear
                                    .onAppear {
                                        truncatedSize = geometryProxy.size
                                    }
                            }))
                        
                        if intrinsicSize.height > truncatedSize.height {
                            Text("Show More".local())
                                .foregroundColor(.white)
                                .font(.system(size: 14.zoom(), weight: .semibold))
                        }
                        
                        HStack() {
                            // 点赞数
                            HStack(spacing: 4) {
                                Image(.icCastListHeart)
                                Text("\(vm.postInfo.like_count) " + "likes".local())
                            }
                            // 评论数
                            HStack(spacing: 4) {
                                Image(.icCastListComments)
                                Text("\(vm.postInfo.comment_count) " + "comments".local())
                            }
                        }
                        .foregroundStyle(Color(hex: "#9D9D9D"))
                        .font(.system(size: 12.zoom()))
                    }
                    .padding(.horizontal, 16.zoom())
                    .background(LinearGradient(colors: [.black.opacity(0), .black],
                                               startPoint: .top,
                                               endPoint: .bottom))
                }
                .onTapGesture {
                    DDBurialPoint.shared.coreAction("ins_jumptoins_frompost")
                    DDRoute.shared.toInstagramPostFor(mediaId: vm.postInfo.id)
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("\(vm.getTimeString())")
                        .foregroundStyle(Color.white)
                        .font(.system(size: 16.zoom(), weight: .medium))
                }
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        vm.goBack?()
                    } label: {
                        Image(.icTopnavigationBack)
                        
                    }
                }
            }
        }
    }
}


#Preview {
    DDPostsInfoView(vm: DDPostsInfoViewModel())
}
