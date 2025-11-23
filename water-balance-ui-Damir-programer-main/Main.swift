//
//  Main.swift
//  WaterBalance
//
//  Created by Damir Kamalov on 10.02.2025.
//
import SwiftUI

struct MainView: View {
    @State private var selectedTab: String = "A" 

    var body: some View {
        NavigationView {
            VStack {
                Text("WATER BALANCE")
                    .font(.system(size: 17, weight: .black))
                    .italic()
                    .foregroundColor(Color(red: 5/255, green: 165/255, blue: 239/255))
                    .frame(width: 390, height: 42)

                
                ZStack(alignment: .top) {
                    Rectangle()
                        .fill(
                            LinearGradient(
                                gradient: Gradient(colors: [
                                    Color(red: 212/255, green: 225/255, blue: 248/255),
                                    Color(red: 212/255, green: 225/255, blue: 248/255, opacity: 0)
                                ]),
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .frame(width: 358, height: 332)
                        .cornerRadius(16)

                    Circle()
                        .stroke(lineWidth: 4.0)
                        .foregroundColor(Color.white)
                        .frame(width: 180, height: 180)
                        .offset(y: 32)

                    Circle()
                        .fill(Color(red: 212/255, green: 225/255, blue: 248/255))
                        .frame(width: 160, height: 160)
                        .blur(radius: 10)
                        .overlay(
                            VStack {
                                Text("0%")
                                    .font(.system(size: 36, weight: .bold))
                                    .frame(width:122, height:46)
                                    .foregroundColor(.black)

                                Text("0 out of 2,4 L")
                                    .font(.system(size: 16, weight: .medium))
                                    .frame(width:122, height:34)
                                    .foregroundColor(.black)
                            }
                            .padding(.top, 22)
                        )
                        .offset(y:42)

                    Text("Monday, 25th of November")
                        .font(.system(size: 17, weight: .regular))
                        .padding(.top, 270)
                }
                .padding(.top, 20)

                Text("Add your first drink for today")
                    .font(.system(size: 36, weight: .semibold))
                    .frame(width: 358, height: 92)
                    .padding(.top, 20)
                    .multilineTextAlignment(.center)

                Spacer()

                
                NavigationLink(destination: AddWater()) {
                    Text("Add")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(height: 60)
                        .frame(maxWidth: .infinity)
                        .background(Color(red: 24/255, green: 104/255, blue: 253/255))
                        .cornerRadius(16)
                        .padding(.horizontal, 16)
                }
                .padding(.bottom, 16)


               
            }
            .navigationBarHidden(true)
        }
    }
}

struct MainView_Previews: PreviewProvider {
    static var previews: some View {
        MainView()
    }
}


