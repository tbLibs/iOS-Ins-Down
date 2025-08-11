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


struct DDOB1View: View {
    
    @ObservedObject var vm: DDOB1ViewModel
    
    @State private var selectedIndex = 0  // 当前页索引
    
    var body: some View {
        VStack {
            
            ZStack {
                
                VStack {
                    VideoPlayer(player: vm.player)
                        .frame(width: KWidth, height: KWidth/1090*1540)
                        .onAppear {
                            vm.startPlay(model: vm.dataArr.first!)
                        }
                        .onDisappear {
                            vm.removeObserver()
                        }
                    Spacer()
                    
                }
                
                TabView(selection: $selectedIndex) {
                    
                    ForEach(Array(vm.dataArr.enumerated()), id: \.element.id) { index, model in
                        VStack {
                            Spacer()
                            Text("\(model.title)")
                        }
                        .padding(.bottom, 40.zoom())
                        .tag(index)
                    }
                }
                .tabViewStyle(.page)
                .onChange(of: selectedIndex) { newValue in
                    print(newValue)
                    let model = vm.dataArr[newValue]
                    vm.startPlay(model: model)
                }
                
            }
            .background(.blue)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            Button {
                if selectedIndex >= 2 {
                    vm.pushNext()
                } else {
                    selectedIndex+=1
                }
            } label: {
                Text("Contiue")
                    
            }
            .padding(.bottom, 60.zoom())
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.red)
    }
}

#Preview {
    let vm = DDOB1ViewModel()
    vm.startPlay(model: OB1DataModel())
    return DDOB1View(vm: vm)
}
