//
//  DDPostsFilterView.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import SwiftUI
import BottomSheet

struct DDPostsFilterView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    @Binding var bottomSheetPosition: BottomSheetPosition
    
    var body: some View {
        // 筛选
        HStack {
            HStack {
                Text("Recent".local() + ":")
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 14.zoom()))
                Text(vm.postsSelectRecent.title)
                    .foregroundStyle(Color(hex: "#0F8FFF"))
                    .font(.system(size: 14.zoom()))
                Image(.icCommonDowntarrow)
            }
            .padding(.leading, 16.zoom())
            .onTapGesture {
                // 弹出底部抽屉
                DDCommon.shared.setTabbarHidden(true)
                vm.postsScreeningType = .Recent
                bottomSheetPosition = .dynamic
            }
            Spacer()
            HStack {
                Text("Sort".local() + ":")
                    .foregroundStyle(Color(hex: "#9D9D9D"))
                    .font(.system(size: 14.zoom()))
                Text(vm.postsSelectSort.title)
                    .foregroundStyle(Color(hex: "#0F8FFF"))
                    .font(.system(size: 14.zoom()))
                Image(.icCommonDowntarrow)
            }
            .padding(.trailing, 16.zoom())
            .onTapGesture {
                // 弹出底部抽屉
                DDCommon.shared.setTabbarHidden(true)
                vm.postsScreeningType = .Sort
                bottomSheetPosition = .dynamic
            }
        }
        .frame(height: 44.zoom())
        .padding(.top, 8.zoom())
    }
}

#Preview {
    DDPostsFilterView(vm: DDFeedViewModel(), bottomSheetPosition: .constant(.dynamic))
}
