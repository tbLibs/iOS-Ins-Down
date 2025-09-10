//
//  DDFeedTabView.swift
//  ins
//
//  Created by 陶博 on 2025/8/27.
//

import SwiftUI
import UIAdapter


struct DDFeedTabView: View {
    
    @Binding var status: FeedTabType
    
    var body: some View {
        
        HStack(spacing: 0) {
            ForEach(FeedTabType.allCases, id: \.self) { type in
                VStack(spacing: 0) {
                    Text(type.rawValue.local())
                        .foregroundStyle(status == type ? .white : Color(hex: "#9D9D9D"))
                        .font(status == type ? .system(size: 20, weight: .medium) : .system(size: 16))
                        .frame(height: 43.zoom())
                        .frame(maxWidth: .infinity)
                    Rectangle()
                        .fill(status == type ? Color(hex: "#ACACAC") : Color(hex: "#343434"))
                        .frame(height: 0.5)
                }
                .background(
                    Group {
                        if type == status {
                            LinearGradient(
                                colors: [Color(hex: "#1D1D1D").opacity(0),
                                         Color(hex: "#1D1D1D")],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        } else {
                            Color.clear
                        }
                    }
                    
                )
                .contentShape(Rectangle())
                .onTapGesture {
                    status = type
                }
            }
        }
        .frame(height: 44.zoom())
    }
}

#Preview {
    DDFeedTabView(status: .constant(.Posts))
}
