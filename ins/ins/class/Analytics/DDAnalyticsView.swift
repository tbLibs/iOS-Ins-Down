//
//  DDAnalyticsView.swift
//  ins
//
//  Created by 陶博 on 2025/8/11.
//

import SwiftUI

struct DDAnalyticsView: View {
    
    @ObservedObject var vm: DDAnalyticsViewModel
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: vm.userInfo.profile_pic_url))
                .onTapGesture {
                    vm.openDb()
                }
            HStack {
                Text("\(vm.userInfo.username)-id:")
                Spacer()
                Text("\(vm.userInfo.id)")
            }
            HStack {
                Text("Followers:")
                Spacer()
                Text("\(vm.userInfo.follower_count)")
            }
            
            HStack {
                Text("Following:")
                Spacer()
                Text("\(vm.userInfo.following_count)")
            }
            
            HStack {
                Text("Posts:")
                Spacer()
                Text("\(vm.userInfo.media_count)")
            }
            HStack {
                Text("Date:")
                Spacer()
                Text("\(vm.userInfo.date)")
            }
            Spacer()

        }
        .padding(.bottom, 49+KBottomHeight)
    }
}

#Preview {
    DDAnalyticsView(vm: DDAnalyticsViewModel())
}
