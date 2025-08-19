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

let url = "http://gips3.baidu.com/it/u=3886271102,3123389489&fm=3028&app=3028&f=JPEG&fmt=auto?w=1280&h=960"


struct DDAnalyticsView: View {
    
    @ObservedObject var vm: DDAnalyticsViewModel
    
    var body: some View {
        
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    Image(.analyticsTopBg)
                        .resizable()
                        .frame(maxWidth: .infinity, maxHeight: 280.zoom())
                        .overlay {
                            HStack(spacing: 17.zoom()) {
                                // 帖子总数
                                VStack {
                                    Text("12")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 32.zoom(), weight: .bold))
                                        
                                    Text("Total Posts")
                                        .foregroundStyle(.white.opacity(0.7))
                                        .font(.system(size: 14.zoom()))
                                }
                                .frame(maxWidth: 118.zoom(), maxHeight: 80.zoom())
                                .overlay(alignment: .topTrailing) {
                                    Text("+333")
                                        .padding(.horizontal, 4)
                                        .background(Color(hex: "#2ECC47"))
                                        .foregroundStyle(.white)
                                        .font(.system(size: 11.zoom(), weight: .bold))
                                        .cornerRadius(8)
                                        .frame(height: 16)
                                        
                                }
                                // 头像
                                AsyncImage(url: URL(string: url)) { phase in
                                    switch phase {
                                    case .empty:
                                        ProgressView()
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .scaledToFill()
                                            .clipped()
                                            .cornerRadius(36.zoom())
                                    case .failure:
                                        Color.gray
                                            .cornerRadius(36.zoom())
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                                .frame(width: 72.zoom(), height: 72.zoom())
                                .overlay(content: {
                                    RoundedCorner(radius: 36.zoom())
                                        .stroke(Color.white.opacity(0.7), lineWidth: 2)
                                })
                                
                                // 评论总数
                                VStack {
                                    Text("23")
                                        .foregroundStyle(.white)
                                        .font(.system(size: 32.zoom(), weight: .bold))
                                    Text("Comments")
                                        .foregroundStyle(.white.opacity(0.7))
                                        .font(.system(size: 14.zoom()))
                                }
                                .frame(maxWidth: 118.zoom(), maxHeight: 80.zoom())
                                .overlay(alignment: .topTrailing) {
                                    Text("+3")
                                        .padding(.horizontal, 4)
                                        .background(Color(hex: "#2ECC47"))
                                        .foregroundStyle(.white)
                                        .font(.system(size: 11.zoom(), weight: .bold))
                                        .cornerRadius(8)
                                        .frame(height: 16)
                                }
                            }
                            .padding(.top, 40.zoom())
                        }
                    VStack(spacing: 0) {
                        HStack(spacing: 10) {
                            // Posts
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(hex: "#1B1B1B"))
                                .frame(width: 108.zoom(), height: 65.zoom())
                                .overlay {
                                    VStack {
                                        Text("27")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 24.zoom(), weight: .bold))
                                        Text("Posts")
                                            .foregroundStyle(Color(hex: "#9D9D9D"))
                                            .font(.system(size: 12.zoom()))
                                    }
                                }
                                .overlay(alignment: .topTrailing) {
                                    Text("+3333")
                                        .padding(.horizontal, 4)
                                        .foregroundStyle(Color(hex: "#2ECC47"))
                                        .font(.system(size: 10.zoom(), weight: .medium))
                                        .background(Color(hex: "#2ECC47").opacity(0.2))
                                        .clipShape(RoundedCorner(radius: 12, corners: [.topRight, .bottomLeft]))
                                        
                                }
                            // Likes
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(hex: "#1B1B1B"))
                                .frame(width: 108.zoom(), height: 65.zoom())
                                .overlay {
                                    VStack {
                                        Text("1647")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 24.zoom(), weight: .bold))
                                        Text("Likes")
                                            .foregroundStyle(Color(hex: "#9D9D9D"))
                                            .font(.system(size: 12.zoom()))
                                    }
                                }
                                .overlay(alignment: .topTrailing) {
                                    Text("3333")
                                        .padding(.horizontal, 4)
                                        .foregroundStyle(Color(hex: "#2ECC47"))
                                        .font(.system(size: 10.zoom(), weight: .medium))
                                        .background(Color(hex: "#2ECC47").opacity(0.2))
                                        .clipShape(RoundedCorner(radius: 12, corners: [.topRight, .bottomLeft]))
                                        
                                }
                            // Comments
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color(hex: "#1B1B1B"))
                                .frame(width: 108.zoom(), height: 65.zoom())
                                .overlay {
                                    VStack {
                                        Text("46")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 24.zoom(), weight: .bold))
                                        Text("Comments")
                                            .foregroundStyle(Color(hex: "#9D9D9D"))
                                            .font(.system(size: 12.zoom()))
                                    }
                                }
                                .overlay(alignment: .topTrailing) {
                                    Text("3333")
                                        .padding(.horizontal, 4)
                                        .foregroundStyle(Color(hex: "#2ECC47"))
                                        .font(.system(size: 10.zoom(), weight: .medium))
                                        .background(Color(hex: "#2ECC47").opacity(0.2))
                                        .clipShape(RoundedCorner(radius: 12, corners: [.topRight, .bottomLeft]))
                                        
                                }
                        }
                        .padding(.top, 46.zoom())
                        
                        ForEach(Array(vm.analyticsArr.enumerated()), id: \.element.id) { index, item in
                            HStack(spacing: 12) {
                                Image(item.analyticsType.imageName)
                                    .padding(.vertical, 12.zoom())
                                VStack(alignment: .leading, spacing: 0) {
                                    HStack {
                                        Text("20")
                                            .foregroundStyle(.white)
                                            .font(.system(size: 20.zoom(), weight: .semibold))
                                        
                                        Text("+20")
                                            .font(.system(size: 11.zoom(), weight: .medium))
                                            .frame(height: 17.zoom())
                                            .padding(.horizontal, 6)
                                            .foregroundStyle(Color(hex: "#2ECC47"))
                                            .background(Color(hex: "#2ECC47").opacity(0.2))
                                            .cornerRadius(5)
                                    }
                                    Text(item.analyticsType.titleString)
                                        .foregroundStyle(Color(hex: "#9D9D9D"))
                                        .font(.system(size: 12.zoom()))
                                }
                                Spacer()
                                Image(.icListRightarrow)
                                    .padding(.trailing, 16.zoom())
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
                            
                        }
                    }
                    .background(Color(hex: "#010101"))
                    .clipShape(RoundedCorner(radius: 24, corners: [.topLeft, .topRight]))
                    
                    .overlay(alignment: .top) {
                        // 刷新的btn
                        RoundedRectangle(cornerRadius: 30.zoom())
                            .fill(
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
                                        Text("Update Analysis")
                                            .font(.system(size: 16.zoom(), weight: .semibold))
                                            .foregroundStyle(Color(hex: "#010101"))
                                    }
                                    Spacer()
                                        .frame(maxHeight: 5)
                                    Text("Last updated 0 minutes ago")
                                        .font(.system(size: 12.zoom()))
                                        .foregroundStyle(Color(hex: "#010101").opacity(0.7))
                                }
                            })
                            .padding(.top, -30.zoom())
                            .onTapGesture {
                                debugPrint("点击刷新")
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
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("taobo0505")
                        .foregroundStyle(.white)
                        .font(.system(size: 18.zoom(), weight: .medium))
                }
            }
        }
        
    }
}

#Preview {
    DDAnalyticsView(vm: DDAnalyticsViewModel())
}
