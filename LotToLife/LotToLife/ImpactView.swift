//
//  ImpactView.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//


import SwiftUI
import Charts 

struct ImpactView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Header
                VStack(alignment: .leading, spacing: 4) {
                    Text("Dashboard")
                        .font(.system(size: 32, weight: .bold))
                    Text("Community impact at a glance")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                .padding(.top, 20)

                // 1. Top Stat Cards (Horizontal Scroll)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 16) {
                        StatCard(icon: "building.2.fill", value: "2,847", label: "Total Lots", change: "+12 this month")
                        StatCard(icon: "doc.text.fill", value: "156", label: "Active Proposals", change: "+24 this week")
                        StatCard(icon: "chart.line.uptrend.xyaxis", value: "1,243", label: "Votes This Week", change: "+18% vs last week")
                        StatCard(icon: "person.2.fill", value: "8,932", label: "Community Members", change: "+203 new members")
                    }
                    .padding(.horizontal)
                }

                // 2. Charts Section (Proposals Trend & Category)
                VStack(spacing: 20) {
                    ChartContainer(title: "Proposal Trend") {
                        // Simplified Line Chart Placeholder
                        ProposalLineChart()
                    }
                    
                    ChartContainer(title: "Proposals by Category") {
                        // Simplified Bar Chart Placeholder
                        ProposalBarChart()
                    }
                }
                .padding(.horizontal)

                // 3. Recent Proposals List
                VStack(alignment: .leading, spacing: 12) {
                    Text("Recent Proposals")
                        .font(.headline)
                        .padding(.horizontal)

                    VStack(spacing: 12) {
                        ProposalRow(id: "P-2401", lot: "LOT-2401", ward: "42", title: "Community Garden with Native Plants", votes: "89", status: "Active")
                        ProposalRow(id: "P-2402", lot: "LOT-2403", ward: "15", title: "Solar Panel Installation Project", votes: "76", status: "Active")
                        ProposalRow(id: "P-2403", lot: "LOT-2405", ward: "2", title: "Youth Community Center", votes: "124", status: "Approved", isBlack: true)
                    }
                    .padding(.horizontal)
                }
                
                // Extra padding at bottom so the nav bar doesn't cover content
                Spacer(minLength: 100)
            }
        }
        .background(Color(white: 0.98)) // Very light gray background
    }
}

// MARK: - Supporting Components

struct StatCard: View {
    let icon: String
    let value: String
    let label: String
    let change: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Image(systemName: icon)
                .padding(8)
                .background(Color.black.opacity(0.05))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value).font(.title2).bold()
                Text(label).font(.caption).foregroundColor(.gray)
                Text(change).font(.caption2).foregroundColor(.secondary)
            }
        }
        .padding()
        .frame(width: 160, alignment: .leading)
        .background(Color.white)
        .cornerRadius(16)
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.gray.opacity(0.1), lineWidth: 1))
    }
}

struct ChartContainer<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text(title).font(.headline)
            content
                .frame(height: 200)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.gray.opacity(0.1), lineWidth: 1))
    }
}

struct ProposalRow: View {
    let id: String
    let lot: String
    let ward: String
    let title: String
    let votes: String
    let status: String
    var isBlack: Bool = false
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("\(id) • \(lot) • Ward \(ward)").font(.caption).foregroundColor(.gray)
                Text(title).font(.subheadline).bold()
                Text("\(votes) votes").font(.caption).foregroundColor(.gray)
            }
            Spacer()
            Text(status)
                .font(.caption).bold()
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isBlack ? Color.black : Color.white)
                .foregroundColor(isBlack ? .white : .black)
                .clipShape(Capsule())
                .overlay(Capsule().stroke(Color.gray.opacity(0.2), lineWidth: isBlack ? 0 : 1))
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
    }
}


struct ProposalLineChart: View {
    // Sample data matching your screenshot (Oct to Mar)
    let data = [
        (month: "Oct", value: 45),
        (month: "Nov", value: 60),
        (month: "Dec", value: 80),
        (month: "Jan", value: 95),
        (month: "Feb", value: 120),
        (month: "Mar", value: 160)
    ]

    var body: some View {
        Chart {
            ForEach(data, id: \.month) { item in
                LineMark(
                    x: .value("Month", item.month),
                    y: .value("Proposals", item.value)
                )
                .interpolationMethod(.cardinal) // Makes the line curvy
                .foregroundStyle(.black)
                
                PointMark(
                    x: .value("Month", item.month),
                    y: .value("Proposals", item.value)
                )
                .foregroundStyle(.black)
            }
        }
        .chartYAxis {
            AxisMarks(values: [0, 40, 80, 120, 160])
        }
        .chartXAxis {
            AxisMarks(values: data.map { $0.month })
        }
    }
}


struct ProposalBarChart: View {
    let data = [
        (cat: "Housing", val: 48),
        (cat: "Garden", val: 55),
        (cat: "Solar", val: 28),
        (cat: "Community", val: 28)
    ]

    var body: some View {
        Chart {
            ForEach(data, id: \.cat) { item in
                BarMark(
                    x: .value("Category", item.cat),
                    y: .value("Count", item.val),
                    width: .fixed(40) // Adjust thickness to match UI
                )
                .foregroundStyle(.black)
                .cornerRadius(4)
            }
        }
        .chartYAxis {
            AxisMarks(values: [0, 15, 30, 45, 60])
        }
    }
}
