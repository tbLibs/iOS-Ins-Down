//
//  DDSubscribePreview.swift
//  ins
//
//  Created by 陶博 on 2025/8/15.
//

import SwiftUI
import UIAdapter
import SwiftUIIntrospect
import AlertToast
import TBBasicLib

struct DDSubscribePreview: View {
    
    @ObservedObject var vm: DDSubscribePreviewModel
    
    var body: some View {
        
        NavigationView {
            
            ZStack {
                Image(.bgGuidepage2)
                    .resizable()
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .ignoresSafeArea()
                
                VStack(spacing: 0) {
                    ScrollView {
                        Text("1038")
                            .foregroundStyle(.white)
                            .font(.system(size: 36.zoom(), weight: .heavy))
                        HStack {
                            Text("People become PRO this week".local())
                                .foregroundStyle(.white)
                            Image(systemName: "heart.fill")
                                .foregroundStyle(Color(hex: "#CD1D93"))
                        }
                        Image(.subPreviewLogo)
                            .padding(.top, 32.zoom())
                        Text("It’s a special offer for you".local())
                            .foregroundStyle(.white)
                            .font(.system(size: 20.zoom(), weight: .semibold))
                            .padding(.top, 24.zoom())
                        
                        GeometryReader { _ in
                            VStack(spacing: 12.zoom()) {
                                ForEach(vm.arr) { model in
                                    HStack {
                                        Image(.subPreviewDui)
                                            .padding(.leading, 14.zoom())
                                        VStack(alignment: .leading) {
                                            Spacer()
                                            Text(model.title)
                                                .foregroundStyle(.white)
                                                .font(.system(size: 13.zoom(), weight: .regular))
                                            Text(model.content)
                                                .foregroundStyle(Color(hex: "#8F8F95"))
                                                .font(.system(size: 10.zoom(), weight: .regular))
                                            Spacer()
                                        }
                                    }
                                    .frame(width: KWidth-40.zoom(), height: 60.zoom(), alignment: .leading)
                                    .cornerRadius(12)
                                    .overlay {
                                        RoundedRectangle(cornerRadius: 12, style: .circular)
                                            .stroke(Color(hex: "#38383A"), lineWidth: 1)
                                    }
                                    
                                }
                            }
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        .frame(height: 206.zoom())
                        .padding(.top, 36.zoom())
                        
                    }
                    
                    HStack(spacing: 4) {
                        Text("Try 3 days for free. Then".local())
                        Text(vm.priceStr)
                            .font(.system(size: 17, weight: .medium))
                        Text("/" + "week".local())
                    }
                    .foregroundStyle(.white)
                    .font(.system(size: 14.zoom()))
                    .padding(.top, 10.zoom())
                    
                    Button {
                        DDBurialPoint.shared.burialPoint("insios_sub", parameters: ["action": "click_sub",
                                                                                    "source": "obpaywall",
                                                                                    "type": "week",
                                                                                    "product_id": weekly4_99])
                        vm.clickContinue?()
                    } label: {
                        Text("Continue".local())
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
                    .font(.system(size: 10.zoom()))
                    .padding(.top, 26.zoom())
                    
                    Spacer()
                }
                
            }
            .toolbar {
                // X
                ToolbarItem(placement: .topBarLeading) {
                    Button {
//                        DDRoute.shared.setNormalRootVC()
                        vm.clickX?()
                    } label: {
                        Image(.subPreviewClose)
                    }

                }
                // Restore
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
            AlertToast(type: .regular, title: "restore fail".local())
        })
        .onAppear {
            vm.getProductPrice()
        }
        
        
    }
}

#Preview {
    DDSubscribePreview(vm: DDSubscribePreviewModel())
}
