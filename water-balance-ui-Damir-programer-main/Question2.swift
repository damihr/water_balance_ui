//
//  Question2.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 06.02.2025.
//

import SwiftUI

struct Question2: View {
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    let choices = ["15 minutes", "30 minutes", "45 minutes", "1 hour", "1.5 hours", "2 hours", "3 hours", "4 hours"]
    
    @State private var selectedChoice: Int? = nil 

    var body: some View {
        VStack {
            Text("WATER BALANCE")
                .font(.system(size: 24, weight: .black))
                .italic()
                .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                .padding(.top, 12)
                .padding(.leading, 16)

            Text("Remind me each")
                .font(.system(size: 36, weight: .semibold))
                .foregroundColor(.black)
                .padding(.top, 62)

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

            NavigationLink(destination: Question3()) {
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
        .navigationBarBackButtonHidden(true)
        .navigationBarItems(leading: Button(action: {
            presentationMode.wrappedValue.dismiss()
        }) {
            Image(systemName: "chevron.left")
                .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                .frame(width: 18, height: 24)
                .font(.system(size: 23, weight: .medium))
        })
    }
}


struct ChoiceButton: View {
    var title: String
    var isSelected: Bool
    var onTap: () -> Void

    var body: some View {
        Text(title)
            .font(.system(size: 16, weight: .semibold))
            .foregroundColor(isSelected ? .blue : .black)
            .frame(width: 150, height: 60)
            .background(Color.white)
            .cornerRadius(16)
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                
                    .stroke(isSelected ? Color.blue : Color.white, lineWidth: isSelected ? 3 : 1) 
            )
            .onTapGesture {
                onTap()
            }
    }
}

struct ContentVie_Previews: PreviewProvider {
    static var previews: some View {
        Question2()
    }
}
