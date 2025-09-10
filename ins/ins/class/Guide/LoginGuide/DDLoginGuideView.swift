//
//  DDLoginGuideView.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import SwiftUI
import UIAdapter
import TBBasicLib

struct DDLoginGuideView: View {
    
    @Environment(\.dismiss) var dismiss
    
    var vm = DDLoginGuideViewModel()
    
    /// tabview的索引
    @State var selectTabIndex = 0
    
    /// 定时器
    let timer = Timer.publish(every: 4.0, on: .main, in: .common).autoconnect()
    
    var body: some View {
        
        NavigationView {
            
            ZStack {
                Color.black
                    .ignoresSafeArea()
                VStack {
                    TabView(selection: $selectTabIndex) {
                        ForEach(Array(vm.guideArr.enumerated()), id: \.element.id) { index, item in
                            VStack(spacing: 0) {
                                Image(item.imageName)
                                    .resizable()
                                    .scaledToFill()
                                    .padding(.top, KStatusBarHeight + 20.zoom())
                                    .ignoresSafeArea(edges: .top)
                                    .frame(width: KWidth, height: 368.zoom(), alignment: .top)
                                    
                                Text(item.title)
                                    .foregroundStyle(.white)
                                    .font(.system(size: 20.zoom(), weight: .bold))
                                Spacer()
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .tag(index)
                        }
                    }
                    .tabViewStyle(.page(indexDisplayMode: .never))
                    .onReceive(timer, perform: { _ in
                        withAnimation {
                            selectTabIndex = (selectTabIndex + 1) % vm.guideArr.count
                        }
                    })
                    .ignoresSafeArea(edges: .top)
                    .frame(maxWidth: .infinity, maxHeight: 400.zoom())
                    PageControl(currentPage: $selectTabIndex, numberOfPages: vm.guideArr.count)
                        .padding(.top, 77.zoom())
                    HStack {
                        Image(.loginLock)
                        Text("Your Instagram account is protected.".local())
                            .foregroundStyle(Color(hex: "#8D8D93"))
                            .font(.system(size: 14, weight: .medium))
                    }
                    Spacer()
                    Button {
                        vm.showLoginVC?()
                    } label: {
                        HStack(spacing: 4) {
                            Image(.loginCarmer)
                            Text("Log in with Instagram".local())
                                .foregroundStyle(.white)
                                .font(.system(size: 16.zoom(), weight: .medium))
                        }
                        
                        .frame(maxWidth: KWidth - 48.zoom(), maxHeight: 54.zoom())
                        .background(
                            LinearGradient(colors: [Color(hex: "#4053D1"),
                                                    Color(hex: "#DF3051"),
                                                    Color(hex: "#FDC858")],
                                           startPoint: .leading,
                                           endPoint: .trailing)
                        )
                        .cornerRadius(16)
                    }
                    
                    Text("We don’t see or store your password.\n We will never inappropriately use your data.".local())
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: 220.zoom())
                        .font(.system(size: 10.zoom()))
                        .foregroundStyle(Color(hex: "#8D8D93"))
                        .padding(.top, 24.zoom())
                        .padding(.bottom, 12.zoom())

                    
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        vm.clickGoBack?()
                    } label: {
                        Image(.icLoginClose)
                    }

                }
            }
        }
        
    }
}

#Preview {
    DDLoginGuideView()
}
