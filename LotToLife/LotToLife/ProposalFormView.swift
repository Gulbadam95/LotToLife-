//
//  ProposalFormView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//

import SwiftUI

struct ProposalFormView: View {
    let lot: CityLot
    var onCancel: () -> Void
    
    @State private var selectedCategory = "Housing"
    @State private var description = ""
    @State private var isAnonymous = false
    let categories = ["Housing", "Garden", "Solar", "Community", "Other"]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Header
            HStack {
                VStack(alignment: .leading) {
                    Text("Propose a Use").font(.title2).bold()
                    Text("\(lot.lotID) • \(lot.address)").font(.caption).foregroundColor(.gray)
                }
                Spacer()
                Button(action: onCancel) {
                    Image(systemName: "xmark.circle.fill").foregroundColor(.gray.opacity(0.5)).font(.title2)
                }
            }
            
            // Category Selector
            VStack(alignment: .leading, spacing: 10) {
                Text("Category").font(.headline)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(categories, id: \.self) { cat in
                            Text(cat)
                                .font(.subheadline).bold()
                                .padding(.horizontal, 16).padding(.vertical, 8)
                                .background(selectedCategory == cat ? Color.black : Color.gray.opacity(0.1))
                                .foregroundColor(selectedCategory == cat ? .white : .black)
                                .cornerRadius(20)
                                .onTapGesture { selectedCategory = cat }
                        }
                    }
                }
            }
            
            // Description Field
            VStack(alignment: .leading, spacing: 10) {
                Text("Your Vision").font(.headline)
                TextEditor(text: $description)
                    .frame(height: 100)
                    .padding(10)
                    .background(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.2)))
                    .overlay(
                        Group {
                            if description.isEmpty {
                                Text("Describe how this lot could benefit the neighborhood...")
                                    .foregroundColor(.gray).padding(.leading, 15).padding(.top, 18)
                            }
                        }, alignment: .topLeading
                    )
            }
            
            Toggle(isOn: $isAnonymous) {
                VStack(alignment: .leading) {
                    Text("Post Anonymously").font(.subheadline).bold()
                    Text("Your name won't be visible to the public").font(.caption2).foregroundColor(.gray)
                }
            }
            .tint(.black)
            
            Button(action: { /* Submit Logic */ }) {
                Text("Submit Proposal")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(description.isEmpty ? Color.gray : Color.black)
                    .foregroundColor(.white)
                    .cornerRadius(25)
            }
            .disabled(description.isEmpty)
        }
        // STYLING MATCHED TO LOTDETAILCARD
        .padding(25)
        .background(Color.white)
        .cornerRadius(30)
        .shadow(color: .black.opacity(0.15), radius: 20)
        .padding(.horizontal, 20)
    }
}
