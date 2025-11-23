//
//  History.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 10.02.2025.
//
import SwiftUI

struct HistoryPage: View {
    var body: some View {
        VStack {
            Text("HISTORY")
                .font(.system(size: 17, weight: .black))
                .italic()
                .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                .frame(width: 390, height: 42)
            Spacer()
            
            HStack {
                Text("Today")
                    .font(.system(size: 20, weight: .semibold))
                    .padding(.leading, 16)
                Spacer()
            }
            
            ForEach(1..<5, id: \.self) { _ in
                VStack{
                HistoryRow(title: "250 ml", value: "12:12")
                Rectangle()
                    .frame(height: 0.5)
                    .foregroundColor(Color(red: 198/255, green: 198/255, blue: 200/255))
                    .padding(.leading, 16)
                }
            }
            .padding(.horizontal, 16)
            
            Spacer()
        }
    }
}

struct HistoryRow: View {
    let title: String
    let value: String

    var body: some View {
        HStack {
            Text(title)
                .foregroundColor(.black)
                .font(.system(size: 17))
            Spacer()
            Text(value)
                .foregroundColor(.gray)
                .font(.system(size: 17))
        }
        .padding(.top, 11)
        .padding(.leading, 16)
    }
}
