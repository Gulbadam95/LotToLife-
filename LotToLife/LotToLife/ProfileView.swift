//
//  ProfileView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//


import SwiftUI

struct ProfileView: View {
    var body: some View {
        ScrollView {
            VStack(spacing: 25) {
                // 1. Profile Header - Moved down with padding
                VStack(spacing: 15) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 100, height: 100)
                        .foregroundColor(.black.opacity(0.8)) // Sleek black/white
                        .background(Circle().fill(Color.white))
                        .shadow(color: .black.opacity(0.05), radius: 10)
                    
                    VStack(spacing: 4) {
                        Text("Alex Rivera")
                            .font(.system(size: 24, weight: .bold))
                        Text("alex.rivera@community.org")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }
                    
                    HStack(spacing: 40) {
                        ProfileStat(label: "Proposals", value: "12")
                        ProfileStat(label: "Votes Cast", value: "48")
                        ProfileStat(label: "Rank", value: "Lead")
                    }
                    .padding(.top, 10)
                }
                .padding(.top, 60) // Moves the profile circle down from the top

                // 2. Member Details - Black & White Aesthetic
                VStack(alignment: .leading, spacing: 18) {
                    Text("Member Details")
                        .font(.system(size: 18, weight: .bold))
                    
                    VStack(spacing: 16) {
                        // Replaced Ward with Zipcode and used black accents
                        InfoRow(icon: "mappin.and.ellipse", label: "Primary Zipcode", value: "60614")
                        InfoRow(icon: "calendar", label: "Joined", value: "Jan 2024")
                        InfoRow(icon: "shield.check.fill", label: "Verified Member", value: "Yes")
                    }
                }
                .padding(20)
                .background(Color.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black.opacity(0.05), lineWidth: 1)
                )
                .padding(.horizontal)

                // 3. My Proposals
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("My Proposals")
                        .font(.system(size: 18, weight: .bold))
                        .padding(.horizontal)

                        VStack(spacing: 12) {
                            // Reusing ProposalRow (Ensure your ProposalRow uses the 'zipcode' string now)
                            ProposalRow(id: "P-2104", lot: "LOT-102", ward: "60614", title: "Urban Reforestation Project", votes: "210", status: "Approved", isBlack: true)
                            
                            ProposalRow(id: "P-1982", lot: "LOT-045", ward: "60614", title: "Neighborhood Tool Library", votes: "45", status: "Under Review")
                            
                            ProposalRow(id: "P-1855", lot: "LOT-912", ward: "60611", title: "Public Bench Installation", votes: "12", status: "Closed")
                            
                            ProposalRow(id: "P-1740", lot: "LOT-203", ward: "60614", title: "Community Compost Hub", votes: "88", status: "Active")
                            
                            ProposalRow(id: "P-1622", lot: "LOT-551", ward: "60605", title: "Solar Street Lighting", votes: "132", status: "Approved", isBlack: true)
                            
                            ProposalRow(id: "P-1509", lot: "LOT-009", ward: "60614", title: "Art Mural - West Wall", votes: "24", status: "Under Review")
                        }
                        .padding(.horizontal)
                    }
                
                Spacer(minLength: 120)
            }
        }
        .background(Color(white: 0.98))
        .ignoresSafeArea()
    }
}

// MARK: - Helper Components

struct ProfileStat: View {
    let label: String
    let value: String
    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.headline)
                .bold()
            Text(label)
                .font(.system(size: 10, weight: .semibold)) // Manual small caps look
                .foregroundColor(.gray)
                .textCase(.uppercase) // This is the correct SwiftUI modifier
        }
    }
}

struct InfoRow: View {
    let icon: String
    let label: String
    let value: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 14))
                .foregroundColor(.black) // Removed blue for B&W look
                .frame(width: 28, height: 28)
                .background(Color.black.opacity(0.03))
                .clipShape(Circle())
            
            Text(label)
                .font(.system(size: 15))
                .foregroundColor(.black.opacity(0.6))
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(.black)
        }
    }
}
