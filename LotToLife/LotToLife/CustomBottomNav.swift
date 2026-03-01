//
//  CustomBottomNav.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import SwiftUI

struct CustomBottomNav: View {
    @Binding var selectedTab: Int // Syncs with ContentView
    
    var body: some View {
        ZStack(alignment: .top) {
            // THE MAIN DOCK BAR
            HStack {
                // Home Button
                Button(action: {
                    withAnimation(.spring()) { selectedTab = 0 }
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: selectedTab == 0 ? "person.crop.circle.fill" : "person.crop.circle")
                        Text("Profile").font(.system(size: 10, weight: .bold))
                    }
                }
                .foregroundColor(selectedTab == 0 ? .black : .gray)
                
                Spacer()
                
                // Dashboard Button
                Button(action: {
                    withAnimation(.spring()) { selectedTab = 2 }
                }) {
                    VStack(spacing: 4) {
                        Image(systemName: selectedTab == 2 ? "square.grid.2x2.fill" : "square.grid.2x2")
                        Text("Impact").font(.system(size: 10, weight: .bold))
                    }
                }
                .foregroundColor(selectedTab == 2 ? .black : .gray)
            }
            .padding(.horizontal, 45)
            .frame(width: 350, height: 75) // Sleek, wider profile
            .background(
                Capsule()
                    .fill(Color.white)
                    .shadow(color: .black.opacity(0.1), radius: 15, x: 0, y: 8)
            )
            
            // THE CENTER "BEAN" BUTTON
            Button(action: {
                withAnimation(.spring()) { selectedTab = 1 }
            }) {
                ZStack {
                    Circle()
                        .fill(.white)
                        .frame(width: 80, height: 80)
                        .overlay(
                            ZStack {
                                // 1. Outer Trim (Black)
                                Circle()
                                    .stroke(Color.black, lineWidth: 2)
                                
                                // 2. Inner Trim (Blue)
                                Circle()
                                    .stroke(Color.blue, lineWidth: 2)
                                    .padding(3)
                            }
                        )
                        .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 5)
                    
                    // Bean / Map Icon
                    Image(systemName: "mappin.and.ellipse")
                        .font(.system(size: 30, weight: .light))
                        .foregroundColor(.black)
                }
            }
            .offset(y: -20) // Makes the Bean pop out of the dock
        }
    }
}
