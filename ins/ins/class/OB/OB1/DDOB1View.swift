//
//  DDOB1View.swift
//  ins
//
//  Created by 陶博 on 2025/8/8.
//

import SwiftUI
import AVFoundation
import AVKit


struct DDOB1View: View {
    
    @ObservedObject var vm: DDOB1ViewModel
    
    var body: some View {
        VStack {
            
            TabView {
                ForEach(vm.dataArr) { index in
                    Text("333\(index)")
                }
//                VideoPlayer(player: vm.player)
//                    .frame(width: 200, height: 200)
//                    .onAppear {
//                        vm.startPlay()
//                    }
//                    .onDisappear {
//                        vm.removeObserver()
//                    }
            }
            .tabViewStyle(.page)
            .background(.blue)
            
            Button {
                
            } label: {
                Text("Contiue")
            }
            
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.red)
    }
}

#Preview {
    let vm = DDOB1ViewModel()
    vm.startPlay()
    return DDOB1View(vm: vm)
}
