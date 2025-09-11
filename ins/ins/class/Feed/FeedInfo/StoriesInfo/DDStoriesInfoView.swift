//
//  DDStoriesInfoView.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import SwiftUI
import Kingfisher
import UIAdapter
import AVKit
import SwiftUIIntrospect

struct DDStoriesInfoView: View {
    
    @ObservedObject var vm: DDStoriesInfoViewModel
    
    var body: some View {
        NavigationView {
            ZStack {
                Color(hex: "010101")
                    .ignoresSafeArea()
                
                if vm.storiesInfo.media_type == 1 {
                    // 单图片
                    KFImage(URL(string: vm.getSingleImageUrl() ?? ""))
                        .resizable()
                        .scaledToFit()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if vm.storiesInfo.media_type == 2 {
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
                }
                // 底部信息
                VStack(alignment: .leading) {
                    Spacer()
                    VStack(alignment: .leading) {
                        HStack() {
                            // 预览量
                            HStack(spacing: 4) {
                                Image(.icCastListEye)
                                Text("\(vm.storiesInfo.total_viewer_count) " + "views".local())
                            }
                            Spacer()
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
                    DDRoute.shared.toInstagramFor(username: RealmDB.shared.getNewUserInfo()?.username ?? "")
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
    DDStoriesInfoView(vm: DDStoriesInfoViewModel())
}
