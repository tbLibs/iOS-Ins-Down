//
//  DDOB1View.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import SwiftUI
import AVFoundation
import AVKit
import UIAdapter
import SwiftUIIntrospect
import TBBasicLib


struct DDOB1View: View {
    
    @ObservedObject var vm: DDOB1ViewModel
    
    @State private var selectedIndex = 0  // 当前页索引
    
    var body: some View {
        ZStack {
            Image("bg_guidepage1")
                .resizable()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .ignoresSafeArea()
            
            
            VStack {
                VideoPlayer(player: vm.player)
                    .disabled(true)
                    .frame(width: KWidth, height: KWidth/1090*1540)
                    .onAppear {
                        vm.startPlay(model: vm.dataArr.first!)
                    }
                    .onDisappear {
                        vm.removeObserver()
                    }
                    .introspect(.videoPlayer, on: .iOS(.v15, .v16, .v17, .v18, .v26)) { videoPlayer in
                        videoPlayer.showsPlaybackControls = false
                    }
                    
                Spacer()
                
            }
            .ignoresSafeArea()
            
            VStack {
                TabView(selection: $selectedIndex) {
                    ForEach(Array(vm.dataArr.enumerated()), id: \.element.id) { index, model in
                        VStack {
                            Spacer()
                            Text("\(model.title)")
                                .multilineTextAlignment(.center)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 20.zoom())
                                .font(.system(size: 20.zoom(), weight: .semibold))
                        }
                        .padding(.bottom, 45.zoom())
                        .tag(index)
                    }
                }
                .tabViewStyle(.page)
                .onChange(of: selectedIndex) { newValue in
                    print(newValue)
                    let model = vm.dataArr[newValue]
                    vm.startPlay(model: model)
                    if selectedIndex == 1 {
                        DDBurialPoint.shared.pageName("insios_OB2_intro2")
                    }
                    if selectedIndex == 2 {
                        DDBurialPoint.shared.pageName("insios_OB2_intro3")
                    }
                }
                
                Button {
                    if selectedIndex == 1 {
                        // 好评弹窗
                        ArmchairTool.shared.showArmchair()
                    }
                    if selectedIndex >= 2 {
                        UserDefaults.standard.set(true, forKey: isNotShowGuide)
                        vm.pushNext()
                        return
                    }
                    selectedIndex+=1
                } label: {
                    Text("Continue".local())
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .foregroundStyle(.white)
                        .font(.system(size: 16, weight: .semibold))
                        .background(Color(hex: "#0984FF"))
                        .cornerRadius(16)
                }
                .frame(width: KWidth-40.zoom(), height: 54.zoom())
                .padding(.bottom, 60.zoom())
                
            }
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    let vm = DDOB1ViewModel()
    vm.startPlay(model: OB1DataModel())
    return DDOB1View(vm: vm)
}
