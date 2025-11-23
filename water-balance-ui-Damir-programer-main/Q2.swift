//
//  Q2.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 12.02.2025.
//
import SwiftUI

struct Q2: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Binding var isTabVisible: Bool
    let choices = ["15 minutes", "30 minutes", "45 minutes", "1 hour", "1.5 hours", "2 hours", "3 hours", "4 hours"]
    
    @State private var selectedChoice: Int? = nil

    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.white.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    Button(action: {
                        presentationMode.wrappedValue.dismiss()
                    }) {
                        Image(systemName: "chevron.left")
                            .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                            .font(.system(size: 23, weight: .medium))
                    }
                    .frame(width: 44, height: 44)

                    Spacer()

     
                    Text("REMINDER")
                        .font(.system(size: 17, weight: .black))
                        .italic()
                        .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))

                    Spacer()
                    
           
                    Spacer()
                        .frame(width: 44)
                }
                
                .frame(width: 390, height: 42)
                .padding(.top, 8)

                Spacer()
                    .frame(height: 24)
               
                
                VStack(spacing: 0) {
                    Text("Remind me each")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundColor(.black)
                        .padding(.top, 142)
                    Rectangle()
                        .fill(Color(red: 212/255, green: 225/255, blue: 248/255))
                        .frame(width: 352, height: 330)
                        .cornerRadius(16)
                        .padding(.top, 30)
                        .overlay(
                            VStack(spacing: 16) {
                                ForEach(0..<4, id: \.self) { row in
                                    HStack(spacing: 16) {
                                        ChoiceButton(title: choices[row * 2], isSelected: selectedChoice == row * 2, onTap: {
                                            selectedChoice = row * 2
                                        })
                                        
                                        ChoiceButton(title: choices[row * 2 + 1], isSelected: selectedChoice == row * 2 + 1, onTap: {
                                            selectedChoice = row * 2 + 1
                                        })
                                    }
                                }
                            }
                            .padding(.top, 30)
                        )
                 
                    NavigationLink(destination: Settings(isTabVisible: $isTabVisible).navigationBarHidden(true)) {
                        Text("Save")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(height: 60)
                            .frame(maxWidth: .infinity)
                            .background(Color(red: 24/255, green: 104/255, blue: 253/255))
                            .cornerRadius(16)
                            .padding(.horizontal, 16)
                    }
                    .padding(.top, 116)

                    Spacer()
                }
                
                .frame(maxHeight: .infinity, alignment: .top)
            }
        }
        .onAppear { isTabVisible = false }
                .onDisappear { isTabVisible = true }
        .navigationBarHidden(true)
    }
}

