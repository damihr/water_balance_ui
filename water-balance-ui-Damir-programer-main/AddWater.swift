//
//  AddWater.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 11.02.2025.
//
import SwiftUI

struct AddWater: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @State private var inputText: String = ""
    
    var body: some View {
        VStack {
 
            HStack {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                        .frame(width: 18, height: 24)
                        .font(.system(size: 23, weight: .medium))
                }
                
                Spacer()
                
                Text("WATER")
                    .font(.system(size: 17, weight: .black))
                    .italic()
                    .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                
                Spacer()
            }
            .frame(width: 390, height: 42)
            .padding(.horizontal, 16)

            Text("Water intake")
                .font(.system(size: 36, weight: .semibold))
                .foregroundColor(.black)
                .padding(.top, 62)

            Rectangle()
                .fill(Color(red: 212/255, green: 225/255, blue: 248/255))
                .frame(width: 358, height: 108)
                .cornerRadius(16)
                .padding(.top, 30)
                .overlay(
                    HStack {
                        Rectangle()
                            .fill(Color.white)
                            .frame(width: 250, height: 60)
                            .cornerRadius(16)
                            .overlay(
                                ZStack {
                                    TextField("Enter", text: $inputText)
                                        .frame(width: 202, height: 28)
                                        .multilineTextAlignment(.center)
                                        .keyboardType(.numberPad)
                                        .foregroundColor(.blue)
                                }
                            )
                            .padding(.top, 30)
                            .padding(.trailing, 16)

                        Text("ML")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(Color.black)
                            .padding(.top, 30)
                    }
                )

            NavigationLink(destination:  MainView().navigationBarHidden(true)) {
                Text("Add")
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
    }
}
