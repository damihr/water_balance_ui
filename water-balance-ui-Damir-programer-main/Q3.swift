//
//  Q3.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 12.02.2025.
//
import SwiftUI

struct Q3: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    @Binding var isTabVisible: Bool
    @State private var inputText: String = ""
    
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

                    
                    Text("WATER BALANCE")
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
                    Text("Daily intake?")
                        .font(.system(size: 36, weight: .semibold))
                        .foregroundColor(.black)
                        .padding(.top, 142)

                    ZStack {
                        Rectangle()
                            .fill(Color(red: 212/255, green: 225/255, blue: 248/255))
                            .frame(width: 358, height: 108)
                            .cornerRadius(16)
                        
                        HStack {
                            Rectangle()
                                .fill(Color.white)
                                .frame(width: 250, height: 60)
                                .cornerRadius(16)
                                .overlay(
                                    TextField("Enter", text: $inputText)
                                        .frame(width: 202, height: 28)
                                        .multilineTextAlignment(.center)
                                        .keyboardType(.numberPad)
                                        .foregroundColor(.blue)
                                )

                            Text("ML")
                                .font(.system(size: 16, weight: .semibold))
                                .foregroundColor(.black)
                                .padding(.leading, 10)
                        }
                    }
                    .padding(.top, 30)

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
