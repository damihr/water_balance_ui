//
//  TabBar.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 12.02.2025.
//

import SwiftUI

struct TabBar: View {
    @Binding var selectedTab: String

    var body: some View {
        HStack {
            Spacer()
            TabButton(title: "Main", imageName: "Main", selectedTab: $selectedTab, tabID: "A")
            Spacer()
            TabButton(title: "Settings", imageName: "Settings", selectedTab: $selectedTab, tabID: "B")
            Spacer()
            TabButton(title: "History", imageName: "History", selectedTab: $selectedTab, tabID: "C")
            Spacer()
        }
    }
}

struct TabButton: View {
    let title: String
    let imageName: String
    @Binding var selectedTab: String
    let tabID: String

    var body: some View {
        VStack {
            Image(imageName)
                .resizable()
                .renderingMode(.template)
                .frame(width: 24, height: 24)
                .foregroundColor(selectedTab == tabID ? Color.blue : Color.gray)

            Text(title)
                .font(.system(size: 10, weight: .medium))
                .foregroundColor(selectedTab == tabID ? Color.blue : Color.gray)
        }
        .frame(width: 75, height: 49)
        .onTapGesture {
            selectedTab = tabID
        }
    }
}
