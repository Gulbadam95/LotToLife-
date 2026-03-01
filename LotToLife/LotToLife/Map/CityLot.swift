//
//  CityLot.swift
//  LotToLife
//
//  Created by Gulbadam Rejepova on 3/1/26.
//


import Foundation
import MapKit

struct CityLot: Identifiable, Hashable {
    let id = UUID()
    let lotID: String
    let address: String
    let zipcode: String
    let zoning: String
    let size: String
    let coordinate: CLLocationCoordinate2D

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: CityLot, rhs: CityLot) -> Bool { lhs.id == rhs.id }
}

// Fixed Data Generator
let sampleLots: [CityLot] = (1...50).map { i in
    
    let lat = Double.random(in: 41.70...41.95)
    let lon = Double.random(in: -87.75...(-87.60))
    
    let zipcodes = ["60605", "60610", "60621", "60622", "60637", "60644", "60651", "60608"]
    let zonings = ["R-3", "R-5", "B-3", "C-1", "M-1"]
    
    return CityLot(
        lotID: "LOT-\(String(format: "%03d", i))",
        address: "\(Int.random(in: 100...9900)) S \(["State", "Halsted", "Michigan", "Western", "Kedzie"].randomElement()!) St",
        zipcode: zipcodes.randomElement()!,
        zoning: zonings.randomElement()!,
        size: "\(Int.random(in: 2500...15000)) sq ft",
        coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon)
    )
}
