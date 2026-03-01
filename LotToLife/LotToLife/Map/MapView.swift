//
//  MapView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import SwiftUI
import MapKit

struct MapView: View {
    @State private var position: MapCameraPosition = .automatic
    @State private var selectedLot: CityLot? = nil
    @State private var isProposing: Bool = false // Tracks if we are in proposal mode

    var body: some View {
        // Use a Group to handle the conditional logic for the popup
        ZStack(alignment: .bottom) {
            Map(position: $position, selection: $selectedLot) {
                ForEach(sampleLots) { lot in
                    Annotation(lot.address, coordinate: lot.coordinate) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.title2)
                            .foregroundColor(.black)
                            .background(Circle().fill(.white))
                            .onTapGesture {
                                withAnimation(.spring(response: 0.4, dampingFraction: 0.8)) {
                                    selectedLot = lot
                                    isProposing = false // Reset mode when selecting new lot
                                }
                            }
                    }
                    .tag(lot)
                }
            }
            .mapStyle(.standard(pointsOfInterest: .excludingAll))
            
            // POPUP LOGIC
            if let lot = selectedLot {
                Group {
                    if isProposing {
                        ProposalFormView(lot: lot) {
                            withAnimation(.spring()) { isProposing = false }
                        }
                    } else {
                        LotDetailCard(lot: lot, onPropose: {
                            withAnimation(.spring()) { isProposing = true }
                        }) {
                            withAnimation(.spring()) { selectedLot = nil }
                        }
                    }
                }
                .transition(.move(edge: .bottom).combined(with: .opacity))
                .padding(.bottom, 160) // Matches your exact measurement
                .zIndex(2)
            }
        }
        .ignoresSafeArea()
    }
}

struct LotDetailCard: View {
    let lot: CityLot
    var onPropose: () -> Void // New callback
    var onClose: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            HStack {
                Text(lot.lotID).font(.system(size: 28, weight: .bold))
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray.opacity(0.5))
                        .font(.title2)
                }
            }
            
            VStack(alignment: .leading, spacing: 12) {
                InfoDetail(label: "Address", value: lot.address)
                InfoDetail(label: "Zoning", value: lot.zoning)
                InfoDetail(label: "Size", value: lot.size)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "sparkles")
                    Text("AI Recommendation").font(.headline)
                }
                Text(getAIRecommendation(for: lot))
                    .font(.subheadline)
                    .lineSpacing(4)
                    .foregroundColor(.black.opacity(0.7))
            }
            .padding()
            .background(Color.black.opacity(0.04))
            .cornerRadius(15)
            
            VStack(spacing: 12) {
                Button("Propose a Use") {
                    onPropose() // Triggers the swap
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.black)
                .foregroundColor(.white)
                .cornerRadius(25)
                
                Button("View Community Ideas") { /* Action */ }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white)
                .foregroundColor(.black)
                .overlay(Capsule().stroke(Color.black, lineWidth: 1.5))
            }
        }
        .padding(25)
        .background(Color.white)
        .cornerRadius(30)
        .shadow(color: .black.opacity(0.15), radius: 20)
        .padding(.horizontal, 20)
    }

    func getAIRecommendation(for lot: CityLot) -> String {
        let recommendations = [
            "R-3": "The residential zoning and mid-sized footprint make this an ideal candidate for a pocket park.",
            "R-5": "Given the high-density residential zoning, this lot is best suited for a small 'urban grove'.",
            "B-3": "This business-zoned lot has high visibility. An outdoor community art gallery would thrive here.",
            "C-1": "The commercial classification suggests this space could support a small container-cafe.",
            "M-1": "As a manufacturing-zoned space, this lot is a great candidate for a native pollinator meadow."
        ]
        return recommendations[lot.zoning] ?? "This lot is well-suited for green space development."
    }
}

// Helper for labels
struct InfoDetail: View {
    let label: String
    let value: String
    var body: some View {
        VStack(alignment: .leading) {
            Text(label).font(.caption).foregroundColor(.gray)
            Text(value).font(.headline).bold()
        }
    }
}
