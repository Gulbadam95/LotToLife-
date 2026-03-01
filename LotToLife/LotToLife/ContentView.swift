//
//  ContentView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import SwiftUI

struct ContentView: View {
   
    @State private var selectedTab = 0
    
    var body: some View {
        ZStack(alignment: .bottom) {
      
            Group {
                if selectedTab == 0 {
                    Color.blue.opacity(0.1).ignoresSafeArea()
                    MapView()
                } else if selectedTab == 1 {
                    Color.white.ignoresSafeArea()
                    ProfileView()
                } else {
                    Color.white.ignoresSafeArea()
                    ImpactView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)

            
            CustomBottomNav(selectedTab: $selectedTab)
                .padding(.bottom, 10)
        }
        .ignoresSafeArea(.keyboard, edges: .bottom)
    }
}
