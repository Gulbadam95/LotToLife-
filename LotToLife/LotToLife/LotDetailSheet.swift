//
//  LotDetailSheet.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//


import SwiftUI

struct LotDetailSheet: View {
    let info: LotInfo
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("LOT-\(String(info.pin.suffix(3)))")
                .font(.system(size: 32, weight: .bold))
                .padding(.top, 10)
            
            VStack(alignment: .leading, spacing: 18) {
                DetailRow(title: "Address", value: info.address)
                DetailRow(title: "Ward", value: info.ward)
                DetailRow(title: "Zoning", value: info.zoning)
                DetailRow(title: "Size", value: info.size)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: "sparkles")
                    Text("AI Recommendation").font(.headline)
                }
                .foregroundColor(.blue)
                
                Text("Based on zoning and neighborhood data, this lot is a prime candidate for a community garden or a sustainable 'Missing Middle' duplex.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            .padding()
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.blue.opacity(0.08))
            .cornerRadius(15)
            
            Spacer()
            
            VStack(spacing: 12) {
                Button("Propose a Use") { }
                    .buttonStyle(MainButtonStyle(color: .black, text: .white))
                
                Button("View Community Ideas") { }
                    .buttonStyle(MainButtonStyle(color: .white, text: .black, border: true))
            }
        }
        .padding(30)
        .presentationDetents([.medium])
        .presentationDragIndicator(.visible)
    }
}

struct DetailRow: View {
    let title: String
    let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title.uppercased())
                .font(.system(size: 11, weight: .bold))
                .foregroundColor(.secondary)
                .tracking(1)
            Text(value)
                .font(.system(size: 17, weight: .semibold))
        }
    }
}

struct MainButtonStyle: ButtonStyle {
    let color: Color
    let text: Color
    var border: Bool = false
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .frame(maxWidth: .infinity)
            .padding()
            .background(color)
            .foregroundColor(text)
            .cornerRadius(30)
            .overlay(Capsule().stroke(Color.black, lineWidth: border ? 1 : 0))
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
    }
}