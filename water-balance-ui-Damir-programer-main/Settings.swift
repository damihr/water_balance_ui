//
//  Settings.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 10.02.2025.
//

import SwiftUI

struct Settings: View {
    @Binding var isTabVisible: Bool
    var body: some View {
        NavigationView {
            ZStack {
                Color.white.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    Text("EDIT")
                        .font(.system(size: 17, weight: .black))
                        .italic()
                        .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                        .frame(width: 390, height: 42)

                    SetRow(title: "Daily intake level", value: "2400 ML", destination: Q3(isTabVisible: $isTabVisible).navigationBarBackButtonHidden(true))
                    SetRow(title: "Your goal", value: "2400 ML", destination: Q1(isTabVisible: $isTabVisible).navigationBarBackButtonHidden(true))
                    SetRow(title: "Reminder", value: "2400 ML", destination: Q2(isTabVisible: $isTabVisible).navigationBarBackButtonHidden(true))
                    
                    Spacer()
                }
                .frame(maxHeight: .infinity, alignment: .top)
            }
            .navigationBarHidden(true)
        }
    }
}

struct SetRow<Destination: View>: View {
    let title: String
    let value: String
    let destination: Destination

    var body: some View {
        HStack {
            Text(title)
                .font(.system(size: 17))
                .foregroundColor(.black)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            NavigationLink(destination: destination) {
                HStack(spacing: 8) {
                    if !value.isEmpty {
                        Text(value)
                            .font(.system(size: 17))
                            .foregroundColor(.gray)
                    }
                    Image(systemName: "chevron.right")
                        .foregroundColor(Color(red: 198/255, green: 198/255, blue: 200/255))
                }
            }
        }
        .frame(height: 44)
        .padding(.horizontal, 16)
        
        Rectangle()
            .frame(height: 0.5)
            .foregroundColor(Color(red: 198/255, green: 198/255, blue: 200/255))
            .padding(.leading, 16)
    }
}

