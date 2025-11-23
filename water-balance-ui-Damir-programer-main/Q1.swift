//
//  Q1.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 12.02.2025.
//

import SwiftUI

struct Q1: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>

    
    @State private var selectedOption: Int? = nil
    @Binding var isTabVisible: Bool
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

     
                    Text("THE GOAL")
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
                    Text("What is your goal?")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundColor(.black)
                        .padding(.top, 142)

                    Rectangle()
                        .fill(Color(red: 212/255, green: 225/255, blue: 248/255))
                        .frame(width: 358, height: 330)
                        .cornerRadius(16)
                        .padding(.top, 30)
                        .overlay(
                            VStack(spacing: 16) {
                                Spacer().frame(height: 16)
                                HStack {
                                    Text("Goal number one")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color.black)
                                        .padding(.leading, 16)
                                    
                                    Spacer()
                                    
                                    ZStack {
                                        Circle()
                                            .stroke(Color.blue, lineWidth: 2)
                                            .frame(width: 20, height: 20)
                                            .background(Circle().fill(Color.white))

                                        if selectedOption == 1 {
                                            Circle()
                                                .fill(Color.blue)
                                                .frame(width: 12, height: 12)
                                        }
                                    }
                                    .padding(.trailing, 16)
                                }
                                .frame(width: 320, height: 60)
                                .background(Color.white)
                                .cornerRadius(16)
                                .onTapGesture {
                                    selectedOption = 1
                                }
                                
                                
                                HStack {
                                    Text("Goal number two")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color.black)
                                        .padding(.leading, 16)
                                    
                                    Spacer()
                                    
                                    ZStack {
                                        Circle()
                                            .stroke(Color.blue, lineWidth: 2)
                                            .frame(width: 20, height: 20)
                                            .background(Circle().fill(Color.white))

                                        if selectedOption == 2 {
                                            Circle()
                                                .fill(Color.blue)
                                                .frame(width: 12, height: 12)
                                        }
                                    }
                                    .padding(.trailing, 16)
                                }
                                .frame(width: 320, height: 60)
                                .background(Color.white)
                                .cornerRadius(16)
                                .onTapGesture {
                                    selectedOption = 2
                                }
                                
                                
                                HStack {
                                    Text("Goal number three")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color.black)
                                        .padding(.leading, 16)
                                    
                                    Spacer()
                                    
                                    ZStack {
                                        Circle()
                                            .stroke(Color.blue, lineWidth: 2)
                                            .frame(width: 20, height: 20)
                                            .background(Circle().fill(Color.white))

                                        if selectedOption == 3 {
                                            Circle()
                                                .fill(Color.blue)
                                                .frame(width: 12, height: 12)
                                        }
                                    }
                                    .padding(.trailing, 16)
                                }
                                .frame(width: 320, height: 60)
                                .background(Color.white)
                                .cornerRadius(16)
                                .onTapGesture {
                                    selectedOption = 3
                                }
                                
                               
                                HStack {
                                    Text("Goal number four")
                                        .font(.system(size: 16, weight: .semibold))
                                        .foregroundColor(Color.black)
                                        .padding(.leading, 16)
                                    
                                    Spacer()
                                    
                                    ZStack {
                                        Circle()
                                            .stroke(Color.blue, lineWidth: 2)
                                            .frame(width: 20, height: 20)
                                            .background(Circle().fill(Color.white))

                                        if selectedOption == 4 {
                                            Circle()
                                                .fill(Color.blue)
                                                .frame(width: 12, height: 12)
                                        }
                                    }
                                    .padding(.trailing, 16)
                                }
                                .frame(width: 320, height: 60)
                                .background(Color.white)
                                .cornerRadius(16)
                                .onTapGesture {
                                    selectedOption = 4
                                }
                            }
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

