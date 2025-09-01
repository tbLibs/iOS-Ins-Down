//
//  DDStoriesFilterView.swift
//  ins
//
//  Created by 陶博 on 2025/9/1.
//

import SwiftUI
import BottomSheet

struct DDStoriesFilterView: View {
    
    @ObservedObject var vm: DDFeedViewModel
    
    @Binding var bottomSheetPosition: BottomSheetPosition
    
    var body: some View {
        // 筛选
        HStack {
            
            Spacer()
            HStack {
                Text("Sort:")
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
    DDStoriesFilterView(vm: DDFeedViewModel(), bottomSheetPosition: .constant(.dynamic))
}
