//
//  Question1.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 06.02.2025.
//
import SwiftUI

struct Question1: View {
    @State private var selectedOption: Int? = nil
    
    var body: some View {
        NavigationView {
            VStack {
                Text("WATER BALANCE")
                    .font(.system(size: 24, weight: .black))
                    .italic()
                    .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                    .padding(.top, 108)
                    .padding(.leading, 16)
                
                Text("What is your goal?")
                    .font(.system(size: 36, weight: .semibold))
                    .foregroundColor(.black)
                    .padding(.top, 62)
                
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
                
                NavigationLink(destination: Question2()) {
                    Text("Next")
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
            .navigationBarHidden(true)
            .navigationBarBackButtonHidden(false)
        }
    }
}

