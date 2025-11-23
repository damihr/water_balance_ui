//
//  Tabs.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 11.02.2025.
//
import SwiftUI

struct Tabs: View {
    @State private var selectedTab: String = "A"
    @State private var isTabVisible: Bool = true // Controls tab visibility

    var body: some View {
        VStack(spacing: 0) {
            if selectedTab == "A" {
                MainView()
                    .onAppear { isTabVisible = true } // Show tab bar
            } else if selectedTab == "B" {
                Settings(isTabVisible: $isTabVisible)
                    .onAppear { isTabVisible = true } // Show tab bar
            } else if selectedTab == "C" {
                HistoryPage()
                    .onAppear { isTabVisible = true } // Show tab bar
            }

            Spacer()

            if isTabVisible {
                TabBar(selectedTab: $selectedTab)
                    .frame(height: 49)
                    .background(Color.white)
            }
        }
    }
}
