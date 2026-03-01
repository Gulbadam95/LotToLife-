//
//  ContentView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import SwiftUI
import MapKit

struct ContentView: View {
    @State private var selectedTab = 1
    @State private var isLoadingWebMap = true
    @State private var selectedLot: LotInfo? = nil
    @State private var searchQuery = ""

    var body: some View {
        ZStack(alignment: .top) {
            // Map Layer
            if selectedTab == 1 {
                WebMapView(isLoading: $isLoadingWebMap) { lot in
                    self.selectedLot = lot
                }
                .ignoresSafeArea()
            }

            // Loading State
            if isLoadingWebMap {
                Color.white.ignoresSafeArea()
                ProgressView().scaleEffect(1.5)
            }

            // Search Bar
            if !isLoadingWebMap && selectedTab == 1 {
                searchBar
                    .padding(.top, 60)
                    .padding(.horizontal, 20)
                    .zIndex(5)
            }

            // Navigation
            VStack {
                Spacer()
                CustomBottomNav(selectedTab: $selectedTab)
                    .padding(.bottom, 10)
            }
            .zIndex(10)
        }
        .ignoresSafeArea(.container, edges: .top)
        // Move sheet to the outermost level so it's not hidden by ZStack layers
        .sheet(item: $selectedLot) { lot in
            LotDetailSheet(info: lot)
        }
    }

    private var searchBar: some View {
        HStack {
            Image(systemName: "magnifyingglass").foregroundColor(.secondary)
            TextField("Search ZIP or Neighborhood", text: $searchQuery)
        }
        .padding(16)
        .background(Capsule().fill(.white).shadow(radius: 10, y: 5))
    }
}

#Preview {
    ContentView()
}
