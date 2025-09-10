//
//  DDSubscribeView.swift
//  ins
//
//  Created by 陶博 on 2025/8/15.
//

import SwiftUI
import UIAdapter
import AlertToast
import TBBasicLib

struct DDSubscribeView: View {
    
    @ObservedObject var vm: DDSubscribeViewModel
    
    var body: some View {
        
        NavigationView {
            ZStack {
                VStack {
                    Color.black
                }
                .ignoresSafeArea()
                VStack {
                    
                    ScrollView {
                        Text("How Your Trial Period Works".local())
                            .foregroundStyle(.white)
                            .font(.system(size: 24.zoom(), weight: .bold))
                            .frame(width: 180.zoom())
                            .padding(EdgeInsets(top: 40.zoom(), leading: 0, bottom: 60.zoom(), trailing: 0))
                        VStack(alignment: .leading, spacing: 0) {
                            ForEach(Array(vm.streamArr.enumerated()), id: \.element.id) { index, model in
                                HStack(alignment: .top ,spacing: 12) {
                                    VStack(spacing: 0) {
                                        Image(model.imageName)
                                        if index != 2 {
                                            Rectangle()
                                                .fill(
                                                    LinearGradient(colors: [Color(hex: "#00326A"),
                                                                            Color(hex: "#000810")],
                                                                   startPoint: .top,
                                                                   endPoint: .bottom)
                                                )
                                                .frame(width: 6.zoom(), height: 78.zoom())
                                        }
                                    }
                                    VStack(alignment: .leading) {
                                        Text(model.title)
                                            .font(.system(size: 16.zoom(), weight: .bold))
                                        Text(model.content)
                                            .font(.system(size: 11.zoom()))
                                    }
                                    .foregroundStyle(.white)
                                }
                                .padding(.leading, 24.zoom())
                            }
                        }
                    }
                    
                    HStack(spacing: 4) {
                        Text("Try 3 days for free. Then".local() + "\(vm.priceStr)" + "/" + "week".local())
                    }
                    .foregroundStyle(.white)
                    .font(.system(size: 14.zoom()))
                    .padding(.top, 10.zoom())
                    
                    Button {
                        DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "click_sub",
                                                                                    "source": "howftwork",
                                                                                    "type": "week",
                                                                                    "product_id": weekly4_99])
                        vm.clickPurchase { res in
                            if res {
                                DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "sub_success",
                                                                                            "source": "howftwork",
                                                                                            "type": "week",
                                                                                            "product_id": weekly4_99])
                            }
                        }
                    } label: {
                        Text("Get it Now!")
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                            .foregroundStyle(.white)
                            .font(.system(size: 16, weight: .semibold))
                            .background(Color(hex: "#0984FF"))
                            .cornerRadius(16)
                    }
                    .frame(width: KWidth-40.zoom(), height: 54.zoom())
                    .padding(.top, 14.zoom())
                    
                    HStack(spacing: 42.zoom()) {
                        Button {
                            vm.clickTermsofUse?()
                        } label: {
                            Text("Terms of Use".local())
                        }
                        Button {
                            vm.clickPrivacyPolicy?()
                        } label: {
                            Text("Privacy Policy".local())
                        }
                    }
                    .foregroundStyle(Color(hex: "#7A7A7A"))
                    .font(.system(size: 10))
                    .padding(.top, 26.zoom())
                    
                    Spacer()
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        DDRoute.shared.setNormalRootVC()
                    } label: {
                        Text("Not Now".local())
                            .foregroundStyle(Color(hex: "#8D8D93"))
                            .font(.system(size: 14.zoom(), weight: .regular))
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        vm.clickRestore()
                    } label: {
                        Text("Restore".local())
                            .foregroundStyle(Color(hex: "#8D8D93"))
                            .font(.system(size: 14.zoom(), weight: .regular))
                    }
                }
            }
        }
        .toast(isPresenting: $vm.isLaoding, alert: {
            AlertToast(type: .loading)
        })
        .toast(isPresenting: $vm.showError, alert: {
            AlertToast(type: .regular, title: "purchase fail".local())
        })
        .onAppear {
            vm.getProductPrice()
        }
        
        
    }
}

#Preview {
    DDSubscribeView(vm: DDSubscribeViewModel())
}
